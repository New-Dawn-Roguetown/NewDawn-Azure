/mob/living/carbon/human/proc/try_tackle(mob/living/carbon/target, datum/thrownthing/throwingdatum)
	if(!target || !iscarbon(target))
		return FALSE
	if(!Adjacent(target))
		return FALSE
	if(target == src)
		return FALSE
	if(stat || target.stat)
		return FALSE

	if(target.has_status_effect(/datum/status_effect/buff/clash))
		tackle_fall(throwingdatum)
		visible_message(span_warning("[src] charges at [target], but is repelled by their guard!"), span_warning("I charge at [target] but am repelled by their guard!"))
		return FALSE

	visible_message(span_danger("[src] charges at [target]!"), span_danger("I charge at [target]!"))
	if(!roll_tackle(target))
		tackle_fall(throwingdatum)
		visible_message(span_warning("[src] fails to tackle [target] and falls!"), span_warning("I fail to tackle [target] and fall!"))
		return FALSE

	is_jumping = FALSE
	throwing = null
	if(throwingdatum)
		throwingdatum.extra = FALSE
	forceMove(get_turf(target))
	target.drop_long_weapons()
	target.Knockdown(TACKLE_KNOCKDOWN)
	Knockdown(TACKLE_KNOCKDOWN)

	playsound(get_turf(src), "punch_hard", 100, TRUE)
	playsound(get_turf(src), "bodyfall", 100, TRUE)
	visible_message(span_boldwarning("[src] tackles [target] to the ground!"), span_boldwarning("I tackle [target] to the ground!"))
	addtimer(CALLBACK(src, PROC_REF(tackle_grab), target), 1)
	return TRUE

/mob/living/carbon/human/proc/roll_tackle(mob/living/carbon/target)
	var/bonus = STAT_MOD(STASTR) + wrestling_bonus()
	bonus += tackle_direction_bonus(target)
	bonus += wrestling_armor_bonus(target)
	return win_wrestling_roll(target, "Tackle", bonus, target.fall_defense())

/mob/living/carbon/human/proc/tackle_direction_bonus(mob/living/target)
	var/angle_diff = abs(dir2angle(get_dir(src, target)) - dir2angle(target.dir))
	if(angle_diff > 180)
		angle_diff = 360 - angle_diff

	if(angle_diff <= 45)
		return TACKLE_BONUS_BEHIND
	if(angle_diff <= 135)
		return TACKLE_BONUS_SIDE
	if(target.cmode)
		return TACKLE_BONUS_FRONT_READY
	return 0

/mob/living/carbon/human/proc/tackle_fall(datum/thrownthing/throwingdatum)
	is_jumping = FALSE
	if(throwingdatum)
		throwingdatum.extra = FALSE
	Knockdown(TACKLE_KNOCKDOWN)
	drop_all_held_items()
	stamina_add(wrestling_stamina_cost(TACKLE_FAIL_STAMINA))
	playsound(get_turf(src), "bodyfall", 100, TRUE)

/mob/living/carbon/human/proc/tackle_grab(mob/living/carbon/target)
	if(QDELETED(target) || !Adjacent(target))
		return

	var/previous_zone = zone_selected
	zone_selected = BODY_ZONE_CHEST
	target.grabbedby(src, TRUE)
	zone_selected = previous_zone
