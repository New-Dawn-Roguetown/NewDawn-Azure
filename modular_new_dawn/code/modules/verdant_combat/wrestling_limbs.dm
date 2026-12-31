/datum/intent/grab/joint_lock
	name = "joint lock"
	desc = "Lock the joint and keep pressing. The pain grows and wears them down while I hold."
	icon_state = "intwist"

/datum/intent/grab/dislocate
	name = "dislocate"
	desc = "Wrench the limb out of its socket. Much easier after holding a joint lock."
	icon_state = "incrack"

GLOBAL_LIST_INIT(dislocate_armor_penalty, list(0, 1, 2, 4))

/obj/item/grabbing
	var/joint_lock_start = 0
	var/joint_lock_next = 0
	var/joint_lock_steps = 0

/obj/item/grabbing/process()
	. = ..()
	if(joint_lock_start && !QDELETED(src))
		process_joint_lock()

/obj/item/bodypart/proc/limb_grab_intents(mob/living/user, precise)
	if(status == BODYPART_ROBOTIC)
		. = list(/datum/intent/grab/move, /datum/intent/grab/twist, /datum/intent/grab/smash)
	else if(owner == user)
		return list(/datum/intent/grab/move, /datum/intent/grab/smash)
	else
		. = list(/datum/intent/grab/move, /datum/intent/grab/joint_lock, /datum/intent/grab/dislocate)

	if(precise == BODY_ZONE_PRECISE_L_HAND || precise == BODY_ZONE_PRECISE_R_HAND)
		. += /datum/intent/grab/disarm
	else if(status != BODYPART_ROBOTIC)
		. += /datum/intent/grab/smash

/obj/item/grabbing/proc/can_work_joint(mob/living/user)
	if(grabbed == user || grab_state <= GRAB_PASSIVE)
		return FALSE
	if(!is_arm_grab() && !is_leg_grab())
		return FALSE
	if(limb_grabbed.status == BODYPART_ROBOTIC)
		return FALSE
	if(HAS_TRAIT(user, TRAIT_PACIFISM))
		to_chat(user, span_warning("Why would I do this? Am I insane?"))
		return FALSE
	return can_use_technique(user)

/obj/item/grabbing/proc/start_joint_lock(mob/living/user)
	if(joint_lock_start)
		to_chat(user, span_info("I am already locking this joint."))
		return
	var/mob/living/target = grabbed
	if(target.stat == DEAD || !can_work_joint(user))
		return

	joint_lock_start = world.time
	joint_lock_next = world.time + JOINT_LOCK_INTERVAL
	joint_lock_steps = 0
	target.visible_message(span_danger("[user] locks [target]'s [parse_zone(sublimb_grabbed)]!"), \
		span_userdanger("[user] locks my [parse_zone(sublimb_grabbed)]!"), span_hear("I hear aggressive shuffling!"), COMBAT_MESSAGE_RANGE)
	playsound(target.loc, 'sound/foley/struggle.ogg', 100, FALSE, -1)
	log_combat(user, target, "joint locked", sublimb_grabbed)

/obj/item/grabbing/proc/stop_joint_lock()
	if(!joint_lock_start)
		return
	joint_lock_start = 0
	joint_lock_steps = 0
	if(grabbee)
		to_chat(grabbee, span_warning("I let go of the joint lock."))

/obj/item/grabbing/proc/can_hold_joint_lock()
	var/mob/living/carbon/target = grabbed
	if(!grabbee || !iscarbon(target) || target.stat == DEAD)
		return FALSE
	if(QDELETED(limb_grabbed) || limb_grabbed.owner != target)
		return FALSE
	if(grab_state <= GRAB_PASSIVE || grabbee.incapacitated())
		return FALSE
	if(grabbee.stamina >= grabbee.max_stamina)
		return FALSE
	return !grabbee.check_arm_grabbed(grabbee.get_held_index_of_item(src))

/obj/item/grabbing/proc/process_joint_lock()
	if(!can_hold_joint_lock())
		stop_joint_lock()
		return
	if(world.time < joint_lock_next)
		return

	joint_lock_next = world.time + JOINT_LOCK_INTERVAL
	grabbee.spend_wrestling_stamina(JOINT_LOCK_STAMINA)
	var/mob/living/carbon/target = grabbed
	target.battered_add(JOINT_LOCK_BATTERED)
	if(HAS_TRAIT(target, TRAIT_NOPAIN))
		return

	joint_lock_steps = min(joint_lock_steps + 1, JOINT_LOCK_MAX_PAIN_STEPS)
	to_chat(target, span_danger("Pain shoots through my [parse_zone(sublimb_grabbed)]!"))
	if(prob(30))
		target.emote("painmoan")

/mob/living/carbon/proc/get_joint_lock_pain()
	var/steps = 0
	for(var/obj/item/grabbing/grab in grabbedby)
		steps = max(steps, grab.joint_lock_steps)
	return steps * JOINT_LOCK_PAIN_RATIO * pain_threshold

/mob/living/proc/limb_armor_class(zone)
	return ARMOR_CLASS_NONE

/mob/living/carbon/human/limb_armor_class(zone)
	. = ARMOR_CLASS_NONE
	for(var/obj/item/clothing/worn in worn_armor_slots())
		if(worn.obj_broken || !zone2covered(zone, worn.body_parts_covered_dynamic))
			continue
		. = max(., worn.armor_class)

/obj/item/grabbing/proc/try_dislocate(mob/living/user)
	if(istype(user.rmb_intent, /datum/rmb_intent/weak))
		to_chat(user, span_warning("I am holding back too much for this."))
		return
	if(!can_work_joint(user))
		return
	if(limb_grabbed.has_wound(/datum/wound/dislocation))
		to_chat(user, span_warning("It is already out of its socket!"))
		return

	var/mob/living/carbon/target = grabbed
	var/obj/item/bodypart/limb = limb_grabbed
	var/zone = sublimb_grabbed
	var/was_locked = !!joint_lock_start

	user.spend_wrestling_stamina(DISLOCATE_STAMINA)
	var/bonus = STAT_MOD(user.STASTR) + user.wrestling_bonus() + dislocate_bonus(target)
	if(!user.win_wrestling_roll(target, "Dislocate", bonus, get_stat_target(target.STACON, target.wrestling_bonus())))
		target.visible_message(span_warning("[user] fails to wrench [target]'s [parse_zone(zone)]!"), \
			span_danger("[user] fails to wrench my [parse_zone(zone)]!"), span_hear("I hear aggressive shuffling!"), COMBAT_MESSAGE_RANGE)
		playsound(target.loc, 'sound/foley/struggle.ogg', 100, FALSE, -1)
		if(was_locked)
			stop_joint_lock()
		else
			release_grab()
		return

	stop_joint_lock()
	target.next_attack_msg.Cut()
	var/datum/wound/dislocation = limb.add_wound(/datum/wound/dislocation, FALSE, TRUE)
	target.apply_damage(DISLOCATE_DAMAGE, BRUTE, limb, 0)
	var/wound_text = target.next_attack_msg.Join()
	target.next_attack_msg.Cut()
	if(!dislocation)
		to_chat(user, span_warning("The joint doesn't give!"))
		return
	target.visible_message(span_danger("[user] wrenches [target]'s [parse_zone(zone)]![wound_text]"), \
		span_userdanger("[user] wrenches my [parse_zone(zone)]![wound_text]"), span_hear("I hear a sickening crack!"), COMBAT_MESSAGE_RANGE)
	log_combat(user, target, "dislocated", zone)

/obj/item/grabbing/proc/dislocate_bonus(mob/living/carbon/target)
	. = 0
	if(!joint_lock_start)
		. -= DISLOCATE_QUICK_PENALTY
	else if(world.time >= joint_lock_start + DISLOCATE_LOCKED_TIME)
		. += DISLOCATE_LOCKED_BONUS

	. -= GLOB.dislocate_armor_penalty[target.limb_armor_class(sublimb_grabbed) + 1]
	if(HAS_TRAIT(target, TRAIT_CRITICAL_RESISTANCE))
		. -= DISLOCATE_TOUGH_PENALTY
