#define ERP_MESSAGE_COOLDOWN (10 SECONDS)
#define ERP_CAUSTIC_PAIN 5
#define ERP_SORENESS_PER_PAIN 0.1
#define ERP_SORENESS_DIVISOR 200
#define ERP_FULLNESS_PER_CLIMAX 25

GLOBAL_LIST_EMPTY(erp_links)

/datum/erp_link
	var/datum/erp_panel/panel
	var/datum/erp_action/action
	var/mob/living/carbon/human/actor
	var/mob/living/carbon/human/target
	var/speed = SEX_SPEED_MID
	var/force = SEX_FORCE_MID
	var/finish_mode = ERP_FINISH_ACTOR
	var/hidden = FALSE
	var/next_tick = 0
	var/next_message = 0

	var/static/list/force_adverbs = list(
		list("gently", "carefully", "tenderly", "gingerly", "delicately", "lazily"),
		list("firmly", "vigorously", "eagerly", "steadily", "intently"),
		list("roughly", "carelessly", "forcefully", "fervently", "fiercely"),
		list("brutally", "violently", "relentlessly", "savagely", "mercilessly"),
	)
	var/static/list/speed_adverbs = list(
		list("slowly", "languidly", "unhurriedly"),
		list("steadily", "rhythmically", "evenly"),
		list("quickly", "hurriedly", "hastily"),
		list("frantically", "feverishly", "ceaselessly"),
	)
	var/static/list/hidden_adverbs = list("subtly", "sneakily", "covertly", "stealthily", "quietly")
	var/static/list/force_spans = list("love_low", "love_mid", "love_high", "love_extreme")
	var/static/list/rate_multipliers = list(1, 1.5, 2, 2.5)

/datum/erp_link/New(datum/erp_panel/new_panel, datum/erp_action/new_action, mob/living/carbon/human/new_target)
	. = ..()
	panel = new_panel
	action = new_action
	actor = panel.owner
	target = new_target
	speed = panel.speed
	force = panel.force
	finish_mode = panel.finish_mode
	hidden = panel.hidden
	GLOB.erp_links += src
	RegisterSignal(actor, COMSIG_QDELETING, PROC_REF(on_participant_deleted))
	if(target != actor)
		RegisterSignal(target, COMSIG_QDELETING, PROC_REF(on_participant_deleted))

/datum/erp_link/Destroy()
	STOP_PROCESSING(SSfastprocess, src)
	GLOB.erp_links -= src
	UnregisterSignal(actor, COMSIG_QDELETING)
	if(target != actor)
		UnregisterSignal(target, COMSIG_QDELETING)
	panel = null
	action = null
	actor = null
	target = null
	return ..()

/datum/erp_link/proc/on_participant_deleted()
	SIGNAL_HANDLER
	qdel(src)

/datum/erp_link/proc/start()
	log_combat(actor, target, "started ERP action \"[action.name]\" on")
	announce(action.message_start, "love_low")
	action.on_start(src)
	schedule_tick()
	START_PROCESSING(SSfastprocess, src)

/datum/erp_link/proc/stop(reason)
	if(QDELETED(src))
		return
	if(reason)
		to_chat(actor, span_warning("[reason]"))
	log_combat(actor, target, "stopped ERP action \"[action.name]\" on")
	announce(action.message_finish, "love_low")
	action.on_finish(src)
	qdel(src)

/datum/erp_link/proc/schedule_tick()
	next_tick = world.time + action.interval / rate_multipliers[speed]

/datum/erp_link/process()
	var/reason = get_interrupt_reason()
	if(reason)
		stop(reason)
		return
	if(world.time < next_tick)
		return
	reason = action.get_block_reason(new /datum/erp_context(actor, target), src)
	if(reason)
		stop(reason)
		return
	schedule_tick()
	perform_tick()

/datum/erp_link/proc/get_interrupt_reason()
	var/reason = get_erp_block_reason(actor, target)
	if(reason)
		return reason
	if(actor.Adjacent(target))
		return null
	var/datum/erp_context/context = new(actor, target)
	if(!context.adjacent)
		return "[target] is too far away."
	return null

/datum/erp_link/proc/perform_tick()
	if(!actor.stamina_add(action.stamina_cost * rate_multipliers[force]))
		stop("I am too exhausted to go on.")
		return

	if(world.time >= next_message)
		next_message = world.time + ERP_MESSAGE_COOLDOWN
		announce(action.message_tick, force_spans[force])
	action.play_tick_sound(src)
	if(action.thrust && !hidden)
		do_thrust_animate(actor, target)
	action.on_tick(src)
	if(QDELETED(src))
		return

	var/shared = max(1, panel.count_links())
	var/mob/living/carbon/human/acting = actor
	var/mob/living/carbon/human/receiving = target
	var/actor_gain = get_arousal_gain(acting, receiving, action.actor_organ, action.actor_arousal) / shared
	var/target_gain = get_arousal_gain(receiving, acting, action.target_organ, action.target_arousal) / shared
	var/actor_hurt = get_pain(acting, action.actor_organ, action.actor_pain)
	var/target_hurt = get_pain(receiving, action.target_organ, action.get_target_pain(src))
	if(is_partner_limp())
		target_gain *= 0.5
		target_hurt *= 0.5

	if(acting == receiving)
		apply_effect(acting, acting, actor_gain + target_gain, max(actor_hurt, target_hurt), TRUE)
		return
	apply_effect(acting, receiving, actor_gain, actor_hurt, TRUE)
	apply_effect(receiving, acting, target_gain, target_hurt, FALSE)

/datum/erp_link/proc/apply_effect(mob/living/carbon/human/receiver, mob/living/carbon/human/other, arousal_gain, pain, giving)
	if(QDELETED(src) || (!arousal_gain && !pain))
		return
	if(receiver != other && HAS_TRAIT(other, TRAIT_CAUSTIC))
		var/datum/component/arousal/arousal = receiver.GetComponent(/datum/component/arousal)
		arousal?.damage_from_pain(ERP_CAUSTIC_PAIN)
		arousal?.try_do_pain_effect(ERP_CAUSTIC_PAIN, giving)
	SEND_SIGNAL(receiver, COMSIG_SEX_RECEIVE_ACTION, arousal_gain, pain, giving, force, speed)

/datum/erp_link/proc/get_arousal_gain(mob/living/carbon/human/owner, mob/living/carbon/human/partner, organ_id, base_gain)
	if(!base_gain)
		return 0
	var/datum/erp_profile/profile = owner.client?.prefs?.get_erp_profile()
	if(!profile)
		return base_gain
	return base_gain * profile.get_sensitivity(organ_id) * profile.get_kink_multiplier(owner, partner, src)

/datum/erp_link/proc/get_pain(mob/living/carbon/human/owner, organ_id, base_pain)
	if(!base_pain)
		return 0
	var/datum/erp_body/body = owner.get_erp_body()
	var/pain = base_pain * (1 + body.get_soreness(organ_id) / ERP_SORENESS_DIVISOR)
	if(force >= SEX_FORCE_HIGH)
		body.add_soreness(organ_id, pain * force * ERP_SORENESS_PER_PAIN)
	return pain

/datum/erp_link/proc/is_partner_limp()
	if(action.actor_organ != ERP_ORGAN_PENIS || !action.is_climax_inside(ERP_ORGAN_PENIS))
		return FALSE
	var/list/arousal_data = list()
	SEND_SIGNAL(actor, COMSIG_SEX_GET_AROUSAL, arousal_data)
	return arousal_data["arousal"] < AROUSAL_HARD_ON_THRESHOLD

/datum/erp_link/proc/announce(template, span_class)
	var/message = action.render_message(template, src)
	if(!message)
		return
	actor.visible_message("<span class='[span_class]'>[message]</span>", vision_distance = get_message_range())

/datum/erp_link/proc/get_message_range()
	return hidden ? 1 : DEFAULT_MESSAGE_RANGE

/datum/erp_link/proc/get_force_adverb()
	if(hidden)
		return pick(hidden_adverbs)
	return pick(force_adverbs[force])

/datum/erp_link/proc/get_speed_adverb()
	return pick(speed_adverbs[speed])

/datum/erp_link/proc/has_large_breasts(mob/living/carbon/human/owner)
	var/obj/item/organ/breasts/breasts = owner.getorganslot(ORGAN_SLOT_BREASTS)
	return breasts && breasts.breast_size >= BREAST_SIZE_LARGE

/datum/erp_link/proc/get_penis_owner()
	if(action.actor_organ == ERP_ORGAN_PENIS)
		return actor
	if(action.target_organ == ERP_ORGAN_PENIS)
		return target
	return null

/datum/erp_link/proc/is_knotting()
	var/mob/living/carbon/human/penis_owner = get_penis_owner()
	if(!penis_owner || !action.is_climax_inside(ERP_ORGAN_PENIS))
		return FALSE
	if(!penis_owner.has_erp_knot())
		return FALSE
	return panel.use_knot || penis_owner.erp_panel?.use_knot

/mob/living/carbon/human/proc/has_erp_knot()
	var/obj/item/organ/penis/penis = getorganslot(ORGAN_SLOT_PENIS)
	return penis && (penis.penis_type in list(PENIS_TYPE_KNOTTED, PENIS_TYPE_TAPERED_DOUBLE_KNOTTED, PENIS_TYPE_BARBED_KNOTTED))

/datum/erp_link/proc/set_speed(new_speed)
	if(!isnum(new_speed))
		return FALSE
	speed = clamp(round(new_speed), SEX_SPEED_MIN, SEX_SPEED_MAX)
	next_message = 0
	return TRUE

/datum/erp_link/proc/set_force(new_force)
	if(!isnum(new_force))
		return FALSE
	force = clamp(round(new_force), SEX_FORCE_MIN, SEX_FORCE_MAX)
	next_message = 0
	return TRUE

/datum/erp_link/proc/set_finish_mode(new_mode)
	if(!(new_mode in list(ERP_FINISH_MANUAL, ERP_FINISH_ACTOR, ERP_FINISH_TARGET)))
		return FALSE
	finish_mode = new_mode
	return TRUE

/datum/erp_link/proc/handle_climax(mob/living/carbon/human/climaxer, datum/component/arousal/arousal)
	var/is_actor = climaxer == actor
	var/mob/living/carbon/human/partner = is_actor ? target : actor
	var/datum/erp_action/performed_action = action
	var/organ_id = is_actor ? action.actor_organ : action.target_organ
	if(actor == target && organ_id == ERP_ORGAN_HANDS)
		organ_id = action.target_organ

	playsound(climaxer, 'sound/misc/mat/endout.ogg', 50, TRUE, hidden ? -6 : 0, ignore_walls = FALSE)
	if(climaxer.getorganslot(ORGAN_SLOT_PENIS) && !climaxer.getorganslot(ORGAN_SLOT_TESTICLES))
		climaxer.visible_message("<span class='love_extreme'>[climaxer] climaxes, yet nothing is released!</span>", vision_distance = get_message_range())
		arousal.after_ejaculation(performed_action, climaxer, partner)
		return

	var/inside = action.is_climax_inside(organ_id) && climaxer.get_erp_body().climax_inside
	var/message = action.render_message(is_actor ? action.message_climax_actor : action.message_climax_target, src)
	if(!message || (action.is_climax_inside(organ_id) && !inside))
		message = (organ_id == ERP_ORGAN_PENIS && partner != climaxer) ? "[climaxer] spills over [partner]!" : "[climaxer] shudders in climax!"
	climaxer.visible_message("<span class='love_extreme'>[message]</span>", vision_distance = get_message_range())

	if(inside)
		climax_inside(climaxer, partner, is_actor ? action.target_organ : action.actor_organ)
	else
		log_combat(climaxer, partner, "climaxed with")
		if(!hidden)
			var/mob/living/carbon/human/soiled = organ_id == ERP_ORGAN_PENIS ? partner : climaxer
			new /obj/effect/decal/cleanable/coom(get_turf(soiled))
	arousal.after_ejaculation(performed_action, climaxer, partner)

/datum/erp_link/proc/climax_inside(mob/living/carbon/human/climaxer, mob/living/carbon/human/partner, organ_id)
	log_combat(climaxer, partner, "climaxed inside")
	playsound(partner, 'sound/misc/mat/endin.ogg', 50, TRUE, hidden ? -6 : 0, ignore_walls = FALSE)
	partner.get_erp_body().add_fullness(organ_id, ERP_FULLNESS_PER_CLIMAX)
	climaxer.virginity = FALSE
	if(organ_id == ERP_ORGAN_VAGINA)
		climaxer.try_impregnate(partner)
	if(!is_knotting())
		return
	var/datum/erp_organ/penis/penis = GLOB.erp_organs[ERP_ORGAN_PENIS]
	SEND_SIGNAL(climaxer, COMSIG_SEX_TRY_KNOT, partner, force, penis.get_slots(climaxer))

/datum/erp_link/proc/should_stop_after(mob/living/carbon/human/climaxer)
	switch(finish_mode)
		if(ERP_FINISH_ACTOR)
			return climaxer == actor
		if(ERP_FINISH_TARGET)
			return climaxer == target
	return FALSE

/proc/get_erp_links_of(mob/living/carbon/human/participant)
	. = list()
	for(var/datum/erp_link/link as anything in GLOB.erp_links)
		if(link.actor == participant || link.target == participant)
			. += link

/proc/get_primary_erp_link(mob/living/carbon/human/participant)
	var/highest_gain = -1
	for(var/datum/erp_link/link as anything in get_erp_links_of(participant))
		var/gain = link.actor == participant ? link.action.actor_arousal : link.action.target_arousal
		if(link.actor == link.target)
			gain = max(link.action.actor_arousal, link.action.target_arousal)
		if(gain > highest_gain)
			highest_gain = gain
			. = link

/proc/get_erp_link_between(mob/living/carbon/human/first, mob/living/carbon/human/second)
	for(var/datum/erp_link/link as anything in GLOB.erp_links)
		if(link.actor == first && link.target == second)
			return link
		if(link.actor == second && link.target == first)
			return link
	return null

/proc/finish_erp_links_after_climax(mob/living/carbon/human/climaxer)
	for(var/datum/erp_link/link as anything in get_erp_links_of(climaxer))
		if(link.should_stop_after(climaxer))
			link.stop()

#undef ERP_MESSAGE_COOLDOWN
#undef ERP_CAUSTIC_PAIN
#undef ERP_SORENESS_PER_PAIN
#undef ERP_SORENESS_DIVISOR
#undef ERP_FULLNESS_PER_CLIMAX
