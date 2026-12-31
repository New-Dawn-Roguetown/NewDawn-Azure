/mob/living/proc/wrestling_bonus()
	return skill_combat_bonus(get_skill_level(/datum/skill/combat/wrestling))

/mob/living/proc/submits_to_wrestling()
	return stat != CONSCIOUS || compliance || surrendering

/mob/living/proc/wrestling_situation_bonus(mob/living/target)
	. = 0
	if(cmode && !target.cmode)
		. += WRESTLE_CMODE_BONUS
	else if(!cmode && target.cmode)
		. -= WRESTLE_CMODE_BONUS

	if(target.restrained())
		. += WRESTLE_RESTRAINED_BONUS

	if(istype(rmb_intent, /datum/rmb_intent/strong))
		. += WRESTLE_STANCE_BONUS
	if(istype(target.rmb_intent, /datum/rmb_intent/guard))
		. -= WRESTLE_STANCE_BONUS

/mob/living/proc/wrestling_armor_class()
	return ARMOR_CLASS_NONE

/mob/living/carbon/human/wrestling_armor_class()
	return highest_ac_worn()

/mob/living/proc/wrestling_armor_bonus(mob/living/target)
	return target.wrestling_armor_class() - wrestling_armor_class()

/mob/living/proc/wrestling_size_bonus(mob/living/target)
	if(HAS_TRAIT(target, TRAIT_BIGGUY) && !HAS_TRAIT(src, TRAIT_BIGGUY))
		return -WRESTLE_BIG_TARGET_PENALTY
	return 0

/mob/living/proc/fall_defense()
	return get_stat_target(max(STASTR, STACON), wrestling_bonus())

/mob/living/proc/wrestling_stamina_cost(cost)
	if(istype(rmb_intent, /datum/rmb_intent/strong))
		return cost * WRESTLE_STRONG_STAMINA_MULT
	return cost

/mob/living/proc/spend_wrestling_stamina(cost, skill_used = /datum/skill/combat/wrestling)
	stamina_add(wrestling_stamina_cost(cost), skill_used = skill_used)

/mob/living/proc/roll_wrestling_margin(mob/living/target, technique, bonus, defense)
	if(target.submits_to_wrestling())
		return WRESTLE_CLEAR_MARGIN

	bonus += wrestling_situation_bonus(target)
	var/natural = rand(1, 20)
	var/total = natural + bonus

	var/roll_text = "[technique]: [natural] + [bonus] = [total] vs [defense]"
	if(client?.prefs.showrolls)
		to_chat(src, span_info(roll_text))
	if(target.client?.prefs.showrolls)
		to_chat(target, span_info(roll_text))

	if(!contest_won(natural, total, defense, TRUE))
		return null
	return max(total - defense, 0)

/mob/living/proc/win_wrestling_roll(mob/living/target, technique, bonus, defense)
	return !isnull(roll_wrestling_margin(target, technique, bonus, defense))

/mob/living/proc/drop_long_weapons()
	for(var/obj/item/held_item in held_items)
		if(held_item.wlength >= WLENGTH_LONG)
			dropItemToGround(held_item)
