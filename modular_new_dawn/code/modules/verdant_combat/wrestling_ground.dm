/mob/living/proc/in_ground_grapple()
	if(mobility_flags & MOBILITY_STAND)
		return FALSE
	for(var/mob/living/partner as anything in get_grapple_partners())
		if(!(partner.mobility_flags & MOBILITY_STAND))
			return TRUE
	return FALSE

/mob/living/proc/can_rise_on_legs()
	for(var/obj/item/grabbing/grab in grabbedby)
		if(grab.joint_lock_start && grab.is_leg_grab())
			to_chat(src, span_warning("My leg is locked, I can't stand on it!"))
			return FALSE
	return TRUE

/mob/living/proc/rise_from_hold()
	if(!can_rise_on_legs())
		return FALSE

	var/list/grapplers = get_grapplers()
	if(!length(grapplers))
		return TRUE

	var/mob/living/strongest_holder
	var/strongest_defense
	var/strongest_grip_penalty
	for(var/mob/living/holder as anything in grapplers)
		if(holder.submits_to_wrestling())
			continue
		var/defense = get_stat_target(holder.STASTR, holder.wrestling_bonus())
		var/grip_penalty = 0
		if(length(holder.grabs_on(src)) > 1)
			grip_penalty = STAND_UP_TWO_HANDS_PENALTY
		if(strongest_holder && defense + grip_penalty <= strongest_defense + strongest_grip_penalty)
			continue
		strongest_holder = holder
		strongest_defense = defense
		strongest_grip_penalty = grip_penalty

	if(strongest_holder && !win_rise_roll(strongest_holder, strongest_defense, strongest_grip_penalty))
		visible_message(span_warning("[strongest_holder] keeps [src] on the ground!"), \
			span_warning("[strongest_holder] keeps me on the ground!"), null, COMBAT_MESSAGE_RANGE)
		playsound(loc, 'sound/combat/grabstruggle.ogg', 50, TRUE, -1)
		return FALSE

	for(var/mob/living/holder as anything in grapplers)
		holder.weaken_grabs_on(src)
	return TRUE

/mob/living/proc/win_rise_roll(mob/living/holder, defense, grip_penalty)
	var/athletics_level = get_skill_level(/datum/skill/misc/athletics)
	var/wrestling_level = get_skill_level(/datum/skill/combat/wrestling)
	var/skill_used = /datum/skill/combat/wrestling
	if(athletics_level > wrestling_level)
		skill_used = /datum/skill/misc/athletics

	spend_wrestling_stamina(rand(5, 15), skill_used)
	var/bonus = STAT_MOD(STASTR) + skill_combat_bonus(max(athletics_level, wrestling_level)) - grip_penalty
	return win_wrestling_roll(holder, "Stand up", bonus, defense)

/obj/item/grabbing/proc/try_choke(mob/living/user)
	var/mob/living/carbon/target = grabbed
	if(!iscarbon(target) || !limb_grabbed || grab_state <= GRAB_PASSIVE)
		return
	if(target.stat != CONSCIOUS)
		to_chat(user, span_warning("[target] is already limp in my hands."))
		return
	if(HAS_TRAIT(target, TRAIT_NOBREATH))
		to_chat(user, span_warning("[target] doesn't breathe!"))
		return

	playsound(user.loc, 'sound/foley/struggle.ogg', 100, FALSE, -1)
	user.spend_wrestling_stamina(CHOKE_STAMINA)
	var/choke_damage = choke_damage_on(user, target)
	if(target.stamina < target.max_stamina)
		target.stamina_add(choke_damage * 1.5)
	if(prob(25))
		target.emote("choke")

	var/chokehold_text = ""
	if(chokehold)
		chokehold_text = " with a chokehold"
	target.visible_message(span_danger("[user] [pick("chokes", "strangles")] [target][chokehold_text]!"), \
		span_userdanger("[user] [pick("chokes", "strangles")] me[chokehold_text]!"), span_hear("I hear a sickening sound of pugilism!"), COMBAT_MESSAGE_RANGE, user)
	to_chat(user, span_danger("I [pick("choke", "strangle")] [target][chokehold_text]!"))
	target.adjustChokeOxyLoss(choke_damage)

/obj/item/grabbing/proc/choke_damage_on(mob/living/user, mob/living/carbon/target)
	. = user.STASTR * 0.75
	if(user.STASTR > STRENGTH_SOFTCAP)
		. = STRENGTH_SOFTCAP
	if(chokehold)
		. *= CHOKE_BEHIND_MULT
	if(!(user.mobility_flags & MOBILITY_STAND) && !(target.mobility_flags & MOBILITY_STAND))
		. *= CHOKE_GROUND_MULT

	var/neck_armor = target.getarmor(BODY_ZONE_PRECISE_NECK, "slash")
	if(neck_armor > 0)
		. /= 1 + 0.01 * neck_armor
