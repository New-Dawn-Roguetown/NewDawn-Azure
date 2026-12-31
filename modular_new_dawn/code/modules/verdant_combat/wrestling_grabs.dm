/obj/item/grabbing/proc/is_limb_in(list/zones)
	if(!limb_grabbed || isitem(sublimb_grabbed))
		return FALSE
	return limb_grabbed.body_zone in zones

/obj/item/grabbing/proc/is_chest_grab()
	return is_limb_in(list(BODY_ZONE_CHEST))

/obj/item/grabbing/proc/is_arm_grab()
	return is_limb_in(list(BODY_ZONE_L_ARM, BODY_ZONE_R_ARM))

/obj/item/grabbing/proc/is_leg_grab()
	return is_limb_in(list(BODY_ZONE_L_LEG, BODY_ZONE_R_LEG))

/obj/item/grabbing/proc/is_hand_grab()
	return is_arm_grab() && (sublimb_grabbed in list(BODY_ZONE_PRECISE_L_HAND, BODY_ZONE_PRECISE_R_HAND))

/obj/item/grabbing/proc/weak_grab_intents()
	. = list(/datum/intent/grab/upgrade)
	if(grabbed == grabbee)
		return
	if(is_chest_grab())
		. += /datum/intent/grab/takedown
		. += /datum/intent/grab/throw_down
	else if(is_hand_grab())
		. += /datum/intent/grab/disarm

/obj/item/grabbing/proc/weaken_grab()
	stop_joint_lock()
	if(grab_state <= GRAB_PASSIVE)
		return
	grab_state = GRAB_PASSIVE
	chokehold = FALSE
	set_bleed_suppressing(initial(bleed_suppressing))
	possible_item_intents = weak_grab_intents()
	grabbee.refresh_grab_state()
	grabbee.update_a_intents()

/obj/item/grabbing/proc/release_grab()
	if(grabbee)
		grabbee.dropItemToGround(src, silent = TRUE)
	if(!QDELETED(src))
		qdel(src)

/obj/item/bodypart/proc/release_limb_grabs()
	if(!length(grabbedby))
		return
	var/list/grabs = grabbedby.Copy()
	for(var/obj/item/grabbing/grab in grabs)
		grab.release_grab()

/obj/item/grabbing/proc/can_use_technique(mob/living/user)
	if(user.buckled)
		to_chat(user, span_warning("I can't do this while buckled!"))
		return FALSE
	if(user.badluck(10))
		badluckmessage(user)
		user.stop_pulling(TRUE)
		return FALSE
	return TRUE

/mob/living/proc/grabs_on(atom/movable/target)
	. = list()
	for(var/obj/item/grabbing/grab in held_items)
		if(grab.grabbed == target)
			. += grab

/mob/living/proc/strongest_grab_on(atom/movable/target)
	. = GRAB_PASSIVE
	if(pulling == target && HAS_TRAIT(target, TRAIT_GARROTED))
		. = grab_state
	for(var/obj/item/grabbing/grab as anything in grabs_on(target))
		. = max(., grab.grab_state)

/mob/living/proc/refresh_grab_state()
	if(!pulling || HAS_TRAIT(pulling, TRAIT_GARROTED))
		return
	var/strongest = strongest_grab_on(pulling)
	if(strongest != grab_state)
		setGrabState(strongest)

/mob/living/proc/weaken_grabs_on(atom/movable/target)
	for(var/obj/item/grabbing/grab as anything in grabs_on(target))
		grab.weaken_grab()
	if(pulling == target && !HAS_TRAIT(target, TRAIT_GARROTED))
		setGrabState(GRAB_PASSIVE)

/mob/living/proc/get_grapplers()
	. = list()
	if(isliving(pulledby) && pulledby != src)
		. += pulledby
	for(var/obj/item/grabbing/grab in grabbedby)
		if(grab.grabbee && grab.grabbee != src)
			. |= grab.grabbee

/mob/living/proc/get_grapple_partners()
	. = get_grapplers()
	if(isliving(pulling) && pulling != src)
		. |= pulling

/mob/living/proc/is_grappling_with(mob/living/other)
	return other in get_grapple_partners()

/atom/movable/proc/find_remaining_puller(atom/movable/old_puller)
	if(pulledby && pulledby != old_puller)
		return pulledby
	for(var/obj/item/grabbing/grab in grabbedby)
		var/mob/living/grappler = grab.grabbee
		if(grappler && grappler != old_puller && grappler.pulling == src)
			return grappler
	return null

/mob/living/proc/pick_resist_opponent()
	if(HAS_TRAIT(src, TRAIT_GARROTED))
		return pulledby

	var/mob/living/limb_holder
	for(var/obj/item/grabbing/grab in grabbedby)
		if(!grab.grabbee || grab.grabbee == src || grab.grabbee.pulling != src)
			continue
		if(grab.sublimb_grabbed == zone_selected)
			return grab.grabbee
		if(grab.limb_grabbed?.body_zone == check_zone(zone_selected))
			limb_holder = grab.grabbee

	return limb_holder || pulledby

/mob/living/proc/wrestling_resist(mob/living/grappler, moving_resist)
	if((!grappler.compliance || !compliance) && badluck(7))
		badluckmessage(src)
		return FALSE

	if(moving_resist && client)
		client.move_delay = world.time + 2 SECONDS
	spend_wrestling_stamina(rand(5, 15))

	var/was_upgraded = grappler.strongest_grab_on(src) > GRAB_PASSIVE
	var/defense = get_stat_target(grappler.STASTR, grappler.wrestling_bonus())
	var/bonus = STAT_MOD(max(STASTR, STACON)) + wrestling_bonus()
	bonus += resist_grip_bonus(grappler)
	if(HAS_TRAIT(src, TRAIT_PACIFISM))
		bonus = max(bonus, defense - RESIST_PACIFIST_NEEDED_ROLL - wrestling_situation_bonus(grappler))

	if(!win_wrestling_roll(grappler, "Resist", bonus, defense))
		visible_message(span_warning("[src] struggles to break free from [grappler]'s grip!"), \
			span_warning("I struggle against [grappler]'s grip!"), null, null, grappler)
		to_chat(grappler, span_warning("[src] struggles against my grip!"))
		playsound(loc, 'sound/combat/grabstruggle.ogg', 50, TRUE, -1)
		return FALSE

	visible_message(span_warning("[src] breaks free of [grappler]'s grip!"), \
		span_notice("I break free of [grappler]'s grip!"), null, null, grappler)
	to_chat(grappler, span_danger("[src] breaks free of my grip!"))
	log_combat(grappler, src, "broke grab")
	playsound(loc, 'sound/combat/grabbreak.ogg', 50, TRUE, -1)

	grappler.changeNext_move(was_upgraded ? CLICK_CD_GRABBING : CLICK_CD_GRABBING + 1 SECONDS)
	grappler.release_all_grabs_on(src)
	TIMER_COOLDOWN_START(src, "broke_free", RESIST_REGRAB_COOLDOWN)
	return TRUE

/mob/living/proc/resist_grip_bonus(mob/living/grappler)
	. = 0
	var/list/grabs = grappler.grabs_on(src)
	if(grappler.strongest_grab_on(src) > GRAB_PASSIVE)
		. -= RESIST_UPGRADED_PENALTY
	if(length(grabs) > 1)
		. -= RESIST_TWO_HANDS_PENALTY

	for(var/obj/item/grabbing/grab as anything in grabs)
		if(grab.chokehold)
			. -= RESIST_CHOKEHOLD_PENALTY
			break

	for(var/obj/item/grabbing/grab as anything in grabs_on(grappler))
		if(grab.is_arm_grab())
			. += RESIST_INTERCEPT_BONUS
			break

/mob/living/proc/release_all_grabs_on(mob/living/target)
	if(pulling == target)
		stop_pulling()
	for(var/obj/item/grabbing/grab as anything in grabs_on(target))
		grab.release_grab()

/mob/living/carbon/release_all_grabs_on(mob/living/target)
	. = ..()
	var/obj/item/grabbing/bite/bite = mouth
	if(istype(bite) && bite.grabbed == target)
		bite.release_grab()

/mob/living/proc/win_grab_upgrade(mob/living/target)
	var/bonus = STAT_MOD(STASTR) + wrestling_bonus()
	return win_wrestling_roll(target, "Grab", bonus, get_stat_target(target.STASTR, target.wrestling_bonus()))

/obj/item/grabbing/proc/try_disarm(mob/living/user)
	if(!is_hand_grab() || !can_use_technique(user))
		return

	var/mob/living/carbon/target = grabbed
	var/obj/item/held_item = target.get_item_for_held_index(limb_grabbed.held_index)
	if(!held_item)
		to_chat(user, span_warning("They aren't holding anything in that hand!"))
		return

	user.spend_wrestling_stamina(rand(3, 8))
	var/obj/item/grabbing/enemy_grab = held_item
	if(!istype(enemy_grab))
		enemy_grab = null

	var/bonus = STAT_MOD(user.STASTR) + user.wrestling_bonus()
	if(grab_state > GRAB_PASSIVE)
		bonus += DISARM_UPGRADED_BONUS
	else
		bonus -= DISARM_WEAK_GRAB_PENALTY
	if(held_item.wielded)
		bonus -= DISARM_WIELDED_PENALTY

	var/defense_skill = target.wrestling_bonus()
	if(!enemy_grab)
		defense_skill = skill_combat_bonus(target.get_wskill(held_item))

	var/margin = user.roll_wrestling_margin(target, "Disarm", bonus, get_stat_target(target.STASTR, defense_skill))
	if(isnull(margin))
		target.visible_message(span_notice("[user] struggles to disarm [target]!"))
		playsound(user.loc, 'sound/foley/struggle.ogg', 100, FALSE, -1)
		return

	if(enemy_grab)
		target.visible_message(span_danger("[user] tears [target]'s grip away!"), \
			span_userdanger("[user] tears my grip away!"), span_hear("I hear aggressive shuffling!"), COMBAT_MESSAGE_RANGE)
		playsound(user.loc, 'sound/combat/grabbreak.ogg', 50, TRUE, -1)
		enemy_grab.release_grab()
		return

	if(!target.dropItemToGround(held_item, force = FALSE, silent = FALSE))
		target.visible_message(span_warning("[user] tries to disarm [target] of [held_item], but can't pry it away!"), \
			span_userdanger("[user] tries to disarm me of [held_item], but I keep my grip!"), span_hear("I hear a sickening sound of pugilism!"), COMBAT_MESSAGE_RANGE)
		return

	playsound(user.loc, 'sound/combat/weaponr1.ogg', 100, FALSE, -1)
	log_combat(user, target, "disarmed", held_item)
	if(margin < WRESTLE_CLEAR_MARGIN || QDELETED(held_item))
		target.visible_message(span_danger("[user] disarms [target] of [held_item]!"), \
			span_userdanger("[user] disarms me of [held_item]!"), span_hear("I hear a sickening sound of pugilism!"), COMBAT_MESSAGE_RANGE)
		return

	target.visible_message(span_danger("[user] takes [held_item] from [target]'s hand!"), \
		span_userdanger("[user] takes [held_item] from my hand!"), span_hear("I hear a sickening sound of pugilism!"), COMBAT_MESSAGE_RANGE)
	user.changeNext_move(CLICK_CD_MELEE)
	release_grab()
	user.put_in_active_hand(held_item)
