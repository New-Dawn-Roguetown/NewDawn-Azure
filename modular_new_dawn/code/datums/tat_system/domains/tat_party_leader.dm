/datum/component/tat_party_leader
	var/list/applied_bonuses = list()
	var/refresh_timer

/datum/component/tat_party_leader/Initialize()
	if(!ishuman(parent))
		return COMPONENT_INCOMPATIBLE
	refresh_timer = addtimer(CALLBACK(src, PROC_REF(refresh_bonuses)), TAT_PARTY_LEADER_REFRESH_INTERVAL, TIMER_LOOP | TIMER_STOPPABLE)

/datum/component/tat_party_leader/Destroy(force)
	deltimer(refresh_timer)
	apply_bonuses(list())
	return ..()

/datum/component/tat_party_leader/proc/can_receive_bonus(mob/living/carbon/human/member)
	var/mob/living/carbon/human/leader = parent
	if(member == leader || member.stat == DEAD || member.z != leader.z)
		return FALSE
	return get_dist(leader, member) <= TAT_PARTY_LEADER_AURA_RANGE

/datum/component/tat_party_leader/proc/build_bonuses()
	var/mob/living/carbon/human/leader = parent
	var/list/bonuses = list()
	var/datum/fellowship/fellowship = leader.current_fellowship
	if(leader.stat == DEAD || fellowship?.get_leader() != leader)
		return bonuses

	for(var/mob/living/carbon/human/member in fellowship.get_members())
		if(can_receive_bonus(member))
			bonuses[member] = list(STATKEY_CON = TAT_PARTY_LEADER_MEMBER_CON)

	if(length(bonuses))
		bonuses[leader] = list(
			STATKEY_CON = TAT_PARTY_LEADER_BONUS_CON,
			STATKEY_WIL = TAT_PARTY_LEADER_BONUS_WIL,
			STATKEY_LCK = TAT_PARTY_LEADER_LUCK_PER_MEMBER * length(bonuses),
		)
	return bonuses

/datum/component/tat_party_leader/proc/apply_bonuses(list/bonuses)
	for(var/mob/living/carbon/human/target as anything in applied_bonuses | bonuses)
		if(QDELETED(target))
			continue
		var/list/old_stats = applied_bonuses[target] || list()
		var/list/new_stats = bonuses[target] || list()
		for(var/stat_id in old_stats | new_stats)
			var/difference = new_stats[stat_id] - old_stats[stat_id]
			if(difference)
				target.change_stat(stat_id, difference)
	applied_bonuses = bonuses

/datum/component/tat_party_leader/proc/refresh_bonuses()
	apply_bonuses(build_bonuses())
