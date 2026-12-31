/datum/intent/grab/takedown
	name = "takedown"
	desc = "Drag them to the ground with me. Both of us must be standing."
	icon_state = "intackle"

/datum/intent/grab/throw_down
	name = "throw"
	desc = "Throw them to the ground. I must hold their arm with my other hand, and both of us must be standing."
	icon_state = "inshove"

/obj/item/grabbing
	var/takedown_active = FALSE

/obj/item/grabbing/proc/can_topple(mob/living/user)
	var/mob/living/target = grabbed
	if(!is_chest_grab() || target == user)
		return FALSE
	if(!(target.status_flags & CANPUSH) || HAS_TRAIT(target, TRAIT_PUSHIMMUNE))
		to_chat(user, span_warning("Can't get a grip!"))
		return FALSE
	if(target.buckled)
		to_chat(user, span_warning("I have to get them off [target.buckled] first!"))
		return FALSE
	if(!(user.mobility_flags & MOBILITY_STAND))
		to_chat(user, span_warning("I must stand."))
		return FALSE
	if(!(target.mobility_flags & MOBILITY_STAND))
		to_chat(user, span_warning("They are already on the ground!"))
		return FALSE
	return TRUE

/mob/living/proc/topple_bonus(mob/living/target)
	return STAT_MOD(STASTR) + wrestling_bonus() + wrestling_armor_bonus(target) + wrestling_size_bonus(target)

/obj/item/grabbing/proc/try_throw(mob/living/user)
	if(!can_topple(user) || !can_use_technique(user))
		return

	var/mob/living/target = grabbed
	var/obj/item/grabbing/arm_grab
	for(var/obj/item/grabbing/grab as anything in user.grabs_on(target))
		if(grab.is_arm_grab())
			arm_grab = grab
	if(!arm_grab)
		to_chat(user, span_warning("I need to hold their arm with my other hand!"))
		return
	if(user.check_arm_grabbed(1) || user.check_arm_grabbed(2))
		to_chat(user, span_warning("Someone is grabbing my arm!"))
		return

	user.spend_wrestling_stamina(THROW_STAMINA)
	var/bonus = user.topple_bonus(target)
	if(grab_state > GRAB_PASSIVE || arm_grab.grab_state > GRAB_PASSIVE)
		bonus += THROW_UPGRADED_BONUS

	var/success = user.win_wrestling_roll(target, "Throw", bonus, target.fall_defense())
	user.release_all_grabs_on(target)
	if(!success)
		target.visible_message(span_warning("[user] fails to throw [target] and loses [user.p_their()] grip!"), \
			span_danger("[user] fails to throw me!"), span_hear("I hear aggressive shuffling!"), COMBAT_MESSAGE_RANGE)
		playsound(user.loc, 'sound/foley/struggle.ogg', 100, FALSE, -1)
		return

	target.Knockdown(THROW_KNOCKDOWN)
	target.visible_message(span_danger("[user] throws [target] to the ground!"), \
		span_userdanger("[user] throws me to the ground!"), span_hear("I hear a loud thud!"), COMBAT_MESSAGE_RANGE)
	playsound(target.loc, "bodyfall", 100, TRUE)
	log_combat(user, target, "threw down")

/obj/item/grabbing/proc/try_takedown(mob/living/user)
	if(takedown_active || !can_topple(user) || !can_use_technique(user))
		return

	var/mob/living/target = grabbed
	user.spend_wrestling_stamina(TAKEDOWN_STAMINA)
	target.visible_message(span_danger("[user] starts dragging [target] to the ground!"), \
		span_userdanger("[user] starts dragging me to the ground!"), span_hear("I hear aggressive shuffling!"), COMBAT_MESSAGE_RANGE)
	playsound(user.loc, 'sound/foley/struggle.ogg', 100, FALSE, -1)

	takedown_active = TRUE
	var/completed = move_after(user, TAKEDOWN_TIME, target = target, extra_checks = CALLBACK(src, PROC_REF(can_continue_takedown)))
	if(QDELETED(src))
		return
	if(!completed || !can_continue_takedown())
		takedown_active = FALSE
		to_chat(user, span_warning("My takedown is broken!"))
		return
	takedown_active = FALSE

	var/bonus = user.topple_bonus(target)
	var/list/chest_grabs = list()
	for(var/obj/item/grabbing/grab as anything in user.grabs_on(target))
		if(grab.is_chest_grab())
			chest_grabs += grab
	if(length(chest_grabs) > 1)
		bonus += TAKEDOWN_TWO_HANDS_BONUS
	if(grab_state > GRAB_PASSIVE)
		bonus += TAKEDOWN_UPGRADED_BONUS

	if(user.win_wrestling_roll(target, "Takedown", bonus, target.fall_defense()))
		finish_takedown(user, target)
		return

	user.spend_wrestling_stamina(TAKEDOWN_FAIL_STAMINA)
	target.visible_message(span_warning("[user] fails to take [target] down!"), \
		span_danger("[user] fails to take me down!"), span_hear("I hear aggressive shuffling!"), COMBAT_MESSAGE_RANGE)
	for(var/obj/item/grabbing/grab as anything in chest_grabs)
		if(grab.grab_state > GRAB_PASSIVE)
			grab.weaken_grab()
		else
			grab.release_grab()

/obj/item/grabbing/proc/can_continue_takedown()
	if(QDELETED(src) || !takedown_active || !grabbee)
		return FALSE
	var/mob/living/target = grabbed
	if(!(target.mobility_flags & MOBILITY_STAND) || !(grabbee.mobility_flags & MOBILITY_STAND))
		return FALSE
	return !grabbee.check_arm_grabbed(grabbee.get_held_index_of_item(src))

/obj/item/grabbing/proc/finish_takedown(mob/living/user, mob/living/target)
	user.drop_long_weapons()
	target.drop_long_weapons()
	user.set_resting(TRUE)
	target.set_resting(TRUE)
	target.changeNext_move(TAKEDOWN_ACTION_DELAY)
	target.visible_message(span_danger("[user] takes [target] down to the ground!"), \
		span_userdanger("[user] takes me down to the ground!"), span_hear("I hear a loud thud!"), COMBAT_MESSAGE_RANGE)
	playsound(target.loc, "bodyfall", 100, TRUE)
	log_combat(user, target, "took down")

/mob/living/proc/interrupt_takedown()
	for(var/obj/item/grabbing/grab in held_items)
		grab.takedown_active = FALSE
