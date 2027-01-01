/datum/erp_context
	var/mob/living/carbon/human/actor
	var/mob/living/carbon/human/target
	var/adjacent = FALSE
	var/same_tile = FALSE
	var/grab_state
	var/holding_head = FALSE
	var/list/access_cache = list()

/datum/erp_context/New(mob/living/carbon/human/new_actor, mob/living/carbon/human/new_target)
	. = ..()
	actor = new_actor
	target = new_target
	adjacent = actor.Adjacent(target)
	same_tile = get_turf(actor) == get_turf(target)
	grab_state = actor.get_highest_grab_state_on(target)
	check_severed_heads()

/datum/erp_context/proc/get_severed_head(mob/living/carbon/human/owner)
	var/datum/species/dullahan/species = owner.dna?.species
	if(istype(species) && species.headless)
		return species.my_head
	return null

/datum/erp_context/proc/check_severed_heads()
	var/obj/item/bodypart/head/actor_head = get_severed_head(actor)
	var/obj/item/bodypart/head/target_head = get_severed_head(target)
	if(target_head)
		check_severed_head(target_head, actor)
	if(actor_head)
		check_severed_head(actor_head, target)
	if(actor_head && target_head && actor_head.Adjacent(target_head))
		adjacent = TRUE
		if(get_turf(actor_head) == get_turf(target_head))
			same_tile = TRUE

/datum/erp_context/proc/check_severed_head(obj/item/bodypart/head/head, mob/living/carbon/human/toucher)
	if(toucher.is_holding(head))
		adjacent = TRUE
		same_tile = TRUE
		holding_head = TRUE
		return
	if(!toucher.Adjacent(head))
		return
	adjacent = TRUE
	if(get_turf(head) == get_turf(toucher))
		same_tile = TRUE

/datum/erp_context/proc/has_grab()
	if(actor == target || holding_head)
		return TRUE
	if(target.is_yielding_to(actor))
		return TRUE
	return !isnull(grab_state)

/datum/erp_context/proc/is_exposed(mob/living/carbon/human/owner, zone, datum/erp_action/action)
	if(!zone)
		return TRUE
	var/cache_key = "[owner == actor]-[zone]-[action.check_same_tile]-[action.require_grab]-[action.actor_organ == ERP_ORGAN_MOUTH]"
	if(isnull(access_cache[cache_key]))
		access_cache[cache_key] = check_exposed(owner, zone, action)
	return access_cache[cache_key]

/datum/erp_context/proc/check_exposed(mob/living/carbon/human/owner, zone, datum/erp_action/action)
	if(SEND_SIGNAL(owner, COMSIG_ERP_LOCATION_ACCESSIBLE, action, actor, owner, zone, TRUE, TRUE))
		return TRUE
	if(owner == target && action.actor_organ == ERP_ORGAN_MOUTH)
		if(SEND_SIGNAL(actor, COMSIG_ERP_LOCATION_ACCESSIBLE, action, actor, owner, zone, TRUE, TRUE))
			return TRUE
	if(!owner.get_bodypart(zone))
		return FALSE
	if(owner == target && grab_state >= GRAB_AGGRESSIVE)
		return TRUE
	return get_location_accessible(owner, zone, grabs = TRUE, skipundies = TRUE)
