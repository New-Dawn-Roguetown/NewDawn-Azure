/mob/living/carbon/human/proc/is_erp_adult()
	return age in ALL_AGES_LIST

/mob/living/carbon/human/proc/is_held_for_erp(mob/living/carbon/human/actor)
	if(!isnull(actor.get_highest_grab_state_on(src)))
		return TRUE
	if(istype(buckled, /obj/structure/chair) || istype(buckled, /obj/structure/bed))
		return TRUE
	return restrained()

/mob/living/carbon/human/proc/get_erp_combat_block_reason(mob/living/carbon/human/actor)
	if(actor == src || !cmode)
		return null
	if(defiant)
		return "[src] is Defiant and in combat mode."
	if(!is_held_for_erp(actor))
		return "[src] is in combat mode. They must be grabbed, tied up, or buckled to a chair or bed."
	return null

/mob/living/carbon/human/proc/has_erp_player()
#ifdef LOCALTEST
	return TRUE
#else
	return !isnull(client)
#endif

/proc/get_erp_block_reason(mob/living/carbon/human/actor, mob/living/carbon/human/target)
	if(!istype(actor) || !istype(target) || QDELETED(actor) || QDELETED(target))
		return "There is nobody to touch."
	if(!actor.is_erp_adult() || !target.is_erp_adult())
		return "Both characters must be adults."
	if(!actor.can_do_sex || !target.can_do_sex)
		return "This body is not capable of it."
	if(!actor.has_erp_player())
		return "You are not in control of this body."
	if(actor.stat != CONSCIOUS)
		return "You are not conscious."
	if(target.stat == DEAD)
		return "[target] is dead."
	if(!target.has_erp_player())
		return "[target] is not there."
	return target.get_erp_combat_block_reason(actor)
