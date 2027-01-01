GLOBAL_LIST_INIT(erp_actions, build_erp_actions())

/proc/build_erp_actions()
	. = list()
	for(var/path in subtypesof(/datum/erp_action))
		if(is_abstract(path))
			continue
		var/datum/erp_action/action = new path()
		if(!action.enabled)
			continue
		.[action.get_id()] = action

/datum/erp_action
	abstract_type = /datum/erp_action

	var/name = "Unnamed"
	var/description = ""
	var/category = ERP_CATEGORY_TOUCH
	var/enabled = TRUE
	var/scope = ERP_SCOPE_PARTNER

	var/actor_organ = ERP_ORGAN_BODY
	var/target_organ = ERP_ORGAN_BODY
	var/actor_exposed = TRUE
	var/target_exposed = TRUE

	var/check_incapacitated = TRUE
	var/check_same_tile = TRUE
	var/require_grab = FALSE
	var/needs_toy = FALSE

	var/interval = 3.3 SECONDS
	var/stamina_cost = 0.5
	var/intensity = 2
	var/masturbation = FALSE
	var/thrust = FALSE
	var/sound = ERP_SOUND_NONE

	var/actor_arousal = 0
	var/target_arousal = 0
	var/actor_pain = 0
	var/target_pain = 0

	var/message_start
	var/message_tick
	var/message_finish
	var/message_climax_actor
	var/message_climax_target

/datum/erp_action/proc/get_id()
	return "[type]"

/datum/erp_action/proc/get_organ(organ_id)
	return GLOB.erp_organs[organ_id]

/datum/erp_action/proc/is_visible(mob/living/carbon/human/actor, mob/living/carbon/human/target)
	if(actor == target)
		if(scope == ERP_SCOPE_PARTNER)
			return FALSE
	else if(scope == ERP_SCOPE_SELF)
		return FALSE
	var/datum/erp_organ/used_organ = get_organ(actor_organ)
	var/datum/erp_organ/touched_organ = get_organ(target_organ)
	return used_organ.exists(actor) && touched_organ.exists(target)

/datum/erp_action/proc/get_block_reason(datum/erp_context/context, datum/erp_link/current_link)
	var/mob/living/carbon/human/actor = context.actor
	var/mob/living/carbon/human/target = context.target
	if(!is_visible(actor, target))
		return "The required body part is missing."
	if(!context.adjacent)
		return "[target] is too far away."
	if(check_incapacitated && actor.incapacitated())
		return "You cannot act right now."
	if(check_same_tile && !context.same_tile)
		return "You must share a tile with [target]."
	if(require_grab && !context.has_grab())
		return "You must be grabbing [target]."
	if(needs_toy && !get_toy(actor))
		return "You need a toy in your active hand."

	var/datum/erp_organ/used_organ = get_organ(actor_organ)
	var/datum/erp_organ/touched_organ = get_organ(target_organ)
	if(actor_exposed && !context.is_exposed(actor, used_organ.zone, src))
		return "Covered: your [LOWER_TEXT(used_organ.name)]."
	if(target_exposed && !context.is_exposed(target, touched_organ.zone, src))
		if(actor == target)
			return "Covered: your [LOWER_TEXT(touched_organ.name)]."
		return "Covered: [target]'s [LOWER_TEXT(touched_organ.name)]."

	var/needed_slots = (actor == target && actor_organ == target_organ) ? 2 : 1
	if(used_organ.get_free_slots(actor, current_link) < needed_slots)
		return "Occupied: your [LOWER_TEXT(used_organ.name)]."
	if(touched_organ.get_free_slots(target, current_link) < 1)
		if(actor == target)
			return "Occupied: your [LOWER_TEXT(touched_organ.name)]."
		return "Occupied: [target]'s [LOWER_TEXT(touched_organ.name)]."
	return null

/datum/erp_action/proc/get_toy(mob/living/carbon/human/actor)
	var/obj/item/dildo/toy = actor.get_active_held_item()
	return istype(toy) ? toy : null

/datum/erp_action/proc/get_target_pain(datum/erp_link/link)
	if(!needs_toy)
		return target_pain
	var/obj/item/dildo/toy = get_toy(link.actor)
	return toy ? toy.pleasure : target_pain

/datum/erp_action/proc/is_climax_inside(organ_id)
	if(organ_id != ERP_ORGAN_PENIS)
		return FALSE
	var/other_id = (actor_organ == ERP_ORGAN_PENIS) ? target_organ : actor_organ
	var/datum/erp_organ/other_organ = get_organ(other_id)
	return other_organ.can_be_filled

/datum/erp_action/proc/on_start(datum/erp_link/link)
	return

/datum/erp_action/proc/on_tick(datum/erp_link/link)
	return

/datum/erp_action/proc/on_finish(datum/erp_link/link)
	return

/datum/erp_action/proc/play_tick_sound(datum/erp_link/link)
	var/extra_range = link.hidden ? -6 : -2
	switch(sound)
		if(ERP_SOUND_SLAP)
			var/hit_sound = link.force >= SEX_FORCE_HIGH ? pick(SEX_SOUNDS_HARD) : pick(SEX_SOUNDS_SLOW)
			playsound(link.target, hit_sound, 50, TRUE, extra_range, ignore_walls = FALSE)
		if(ERP_SOUND_WET)
			playsound(link.target, 'sound/misc/mat/fingering.ogg', 30, TRUE, extra_range, ignore_walls = FALSE)
		if(ERP_SOUND_MOUTH)
			var/mob/living/carbon/human/mouth_owner = actor_organ == ERP_ORGAN_MOUTH ? link.actor : link.target
			mouth_owner.make_sucking_noise(link.hidden)

/datum/erp_action/proc/get_data()
	return list(
		"id" = get_id(),
		"name" = name,
		"description" = description,
		"category" = category,
		"actor_organ" = actor_organ,
		"target_organ" = target_organ,
		"needs_grab" = require_grab,
		"needs_toy" = needs_toy,
		"same_tile" = check_same_tile,
		"custom" = FALSE,
	)
