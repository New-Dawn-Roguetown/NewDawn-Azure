/datum/tat_skills
	var/datum/tat_build/owner_build
	var/list/invested = list()
	var/list/domain_points = list()
	var/list/converted_role_points = list()
	var/conversion_pool = 0

/datum/tat_skills/New(datum/tat_build/B)
	. = ..()
	owner_build = B
	reset()

/datum/tat_skills/Destroy()
	owner_build = null
	return ..()

/datum/tat_skills/proc/reset()
	invested = list()
	reset_conversion()

/datum/tat_skills/proc/reset_conversion()
	domain_points = GLOB.tat_default_skill_domain_points.Copy()
	converted_role_points = list()
	for(var/domain in domain_points)
		converted_role_points[domain] = 0
	conversion_pool = 0

/datum/tat_skills/proc/get_default_domain_points(domain)
	return GLOB.tat_default_skill_domain_points[domain]

/datum/tat_skills/proc/get_converted_domain_points(domain)
	return max(0, domain_points[domain] - get_default_domain_points(domain))

/datum/tat_skills/proc/get_base_domain_points(domain)
	return min(domain_points[domain], get_default_domain_points(domain)) + owner_build.get_role_skill_domain_points(domain) - converted_role_points[domain]

/datum/tat_skills/proc/get_total_maximum(domain)
	return domain_points[domain] + owner_build.get_role_skill_domain_points(domain) + owner_build.traits.get_bonus_skill_domain_points(domain) - converted_role_points[domain]

/datum/tat_skills/proc/get_convertible_role_points(domain)
	return max(0, owner_build.get_role_skill_domain_points(domain))

/datum/tat_skills/proc/get_convertible_spent_points(domain)
	var/covered_by_traits = owner_build.traits.get_bonus_skill_domain_points(domain)
	if(domain == TAT_SKILL_DOMAIN_COMBAT)
		covered_by_traits += min(0, get_expert_spent() - get_expert_bonus())
	return max(0, get_spent_points(domain) - covered_by_traits)

/datum/tat_skills/proc/get_base_remaining_points(domain)
	return max(0, domain_points[domain] - get_convertible_spent_points(domain))

/datum/tat_skills/proc/get_role_remaining_points(domain)
	var/role_points = get_convertible_role_points(domain) - converted_role_points[domain]
	var/role_spent = max(0, get_convertible_spent_points(domain) - domain_points[domain])
	return max(0, role_points - role_spent)

/datum/tat_skills/proc/can_give_domain_points(domain, amount)
	if(!(domain in domain_points) || conversion_pool < amount)
		return FALSE
	if(domain == TAT_SKILL_DOMAIN_COMBAT)
		return get_converted_domain_points(domain) + amount <= TAT_COMBAT_CONVERTED_POINT_LIMIT
	return TRUE

/datum/tat_skills/proc/can_take_domain_points(domain, amount)
	if(!(domain in domain_points) || get_remaining_points(domain) < amount)
		return FALSE
	return get_base_remaining_points(domain) + get_role_remaining_points(domain) >= amount

/datum/tat_skills/proc/give_domain_points(domain, amount)
	if(!can_give_domain_points(domain, amount))
		return FALSE
	var/role_amount = min(amount, converted_role_points[domain])
	converted_role_points[domain] -= role_amount
	domain_points[domain] += amount - role_amount
	conversion_pool -= amount
	return TRUE

/datum/tat_skills/proc/take_domain_points(domain, amount)
	if(!can_take_domain_points(domain, amount))
		return FALSE
	var/base_amount = min(amount, get_base_remaining_points(domain))
	domain_points[domain] -= base_amount
	converted_role_points[domain] += amount - base_amount
	conversion_pool += amount
	return TRUE

/datum/tat_skills/proc/sanitize_domain_points()
	var/current_total = conversion_pool
	var/legal_total = 0
	for(var/domain in domain_points)
		current_total += domain_points[domain]
		legal_total += get_default_domain_points(domain) + converted_role_points[domain]
		if(converted_role_points[domain] > get_convertible_role_points(domain) || get_total_maximum(domain) < 0)
			reset_conversion()
			return
	if(current_total != legal_total || get_converted_domain_points(TAT_SKILL_DOMAIN_COMBAT) > TAT_COMBAT_CONVERTED_POINT_LIMIT)
		reset_conversion()

/datum/tat_skills/proc/get_invested_value(skill_type)
	return invested[skill_type] || 0

/datum/tat_skills/proc/get_virtue_value(skill_type, list/rules, list/choice_rules)
	var/total = 0
	for(var/datum/virtue/virtue as anything in owner_build.get_active_virtues())
		for(var/virtue_type in rules)
			if(istype(virtue, virtue_type))
				total += rules[virtue_type][skill_type] || 0
		for(var/virtue_type in choice_rules)
			if(!istype(virtue, virtue_type))
				continue
			for(var/choice in virtue.picked_choices)
				total += choice_rules[virtue_type][choice]?[skill_type] || 0
	return total

/datum/tat_skills/proc/get_virtue_bonus(skill_type)
	return get_virtue_value(skill_type, GLOB.tat_virtue_skill_bonus_rules, GLOB.tat_virtue_choice_skill_bonus_rules)

/datum/tat_skills/proc/get_virtue_cap(skill_type)
	return get_virtue_value(skill_type, GLOB.tat_virtue_skill_cap_bonus_rules, GLOB.tat_virtue_choice_skill_cap_bonus_rules)

/datum/tat_skills/proc/get_raw_bonus_value(skill_type)
	. = owner_build.traits.get_bonus_skill_value(skill_type) + get_virtue_bonus(skill_type)
	if(skill_type == /datum/skill/misc/music)
		. += min(3, owner_build.directions.get_points(TAT_DIRECTION_MUSIC))

/datum/tat_skills/proc/get_bonus_value(skill_type)
	return min(get_raw_bonus_value(skill_type), max(0, get_maximum(skill_type) - get_invested_value(skill_type)))

/datum/tat_skills/proc/get_total_value(skill_type)
	return get_invested_value(skill_type) + get_bonus_value(skill_type)

/datum/tat_skills/proc/is_ranged_skill(skill_type)
	return skill_type in list(/datum/skill/combat/bows, /datum/skill/combat/crossbows, /datum/skill/combat/slings)

/datum/tat_skills/proc/get_arcyne_armament_cap()
	if(!owner_build.has_trait(TRAIT_ARCYNE) && !owner_build.has_trait(TAT_TRAIT_MAGE_INITIATE))
		return 0
	if(owner_build.has_trait(TAT_TRAIT_WARRIOR_EXPERT) || owner_build.has_trait(TAT_TRAIT_EXPERT_ARMAMENT))
		return TAT_SKILL_COMBAT_CAP_TRAIT_EXPERT
	if(owner_build.has_combat_training())
		return TAT_SKILL_COMBAT_CAP_WEAPON_TRAINED
	return TAT_SKILL_COMBAT_CAP_DEFAULT

/datum/tat_skills/proc/get_pugilist_cap(skill_type)
	if(!owner_build.has_combat_training())
		return TAT_SKILL_COMBAT_CAP_WEAPON_TRAINED
	if(skill_type == /datum/skill/combat/unarmed && owner_build.has_trait(TAT_TRAIT_WARRIOR_EXPERT))
		return TAT_SKILL_COMBAT_CAP_TRAIT_MASTER
	return TAT_SKILL_COMBAT_CAP_TRAIT_EXPERT

/datum/tat_skills/proc/get_combat_cap(skill_type)
	if(skill_type == /datum/skill/combat/arcyne)
		return get_arcyne_armament_cap()

	var/cap = TAT_SKILL_COMBAT_CAP_DEFAULT
	var/bonus_cap_unlocked = owner_build.has_combat_training()
	if(is_ranged_skill(skill_type))
		cap = max(cap, owner_build.traits.get_ranged_synergy_value(skill_type))
		if(owner_build.has_trait(TAT_TRAIT_HUNTER_SHOOTER))
			bonus_cap_unlocked = TRUE
	else if(owner_build.has_trait(TAT_TRAIT_WARRIOR_EXPERT))
		cap = TAT_SKILL_COMBAT_CAP_TRAIT_EXPERT
	else if(owner_build.has_combat_training())
		cap = TAT_SKILL_COMBAT_CAP_WEAPON_TRAINED

	if(owner_build.has_trait(TRAIT_CIVILIZEDBARBARIAN) && (skill_type in list(/datum/skill/combat/unarmed, /datum/skill/combat/wrestling)))
		cap = max(cap, get_pugilist_cap(skill_type))
		bonus_cap_unlocked = TRUE

	if(bonus_cap_unlocked)
		cap = max(cap, owner_build.traits.get_skill_cap_bonus_value(skill_type) + get_virtue_cap(skill_type))
	return cap

/datum/tat_skills/proc/get_magic_cap(skill_type)
	switch(skill_type)
		if(/datum/skill/magic/arcane)
			if(owner_build.has_trait(TAT_TRAIT_SPELLBLADE))
				return SKILL_LEVEL_MASTER
			var/cap = min(owner_build.directions.get_points(TAT_DIRECTION_MAGIC), SKILL_LEVEL_EXPERT)
			if(owner_build.has_trait(TRAIT_ARCYNE))
				cap = max(cap, SKILL_LEVEL_JOURNEYMAN)
			return cap
		if(/datum/skill/magic/holy)
			if(!owner_build.traits.has_divine_trait())
				return 0
			return min(owner_build.directions.get_points(TAT_DIRECTION_MIRACLES), SKILL_LEVEL_EXPERT)
	return owner_build.traits.get_skill_cap_bonus_value(skill_type) + get_virtue_cap(skill_type)

/datum/tat_skills/proc/get_noncombat_cap(datum/skill/skill_type)
	return max(initial(skill_type.max_untraited_level), owner_build.traits.get_skill_cap_bonus_value(skill_type))

/datum/tat_skills/proc/get_maximum(skill_type)
	var/cap
	if(ispath(skill_type, /datum/skill/magic))
		cap = get_magic_cap(skill_type)
	else if(ispath(skill_type, /datum/skill/combat))
		cap = get_combat_cap(skill_type)
	else
		cap = get_noncombat_cap(skill_type)
	cap = max(cap, get_virtue_bonus(skill_type), get_virtue_cap(skill_type))
	return min(cap, TAT_SKILL_NONCOMBAT_CAP_ABSOLUTE)

/datum/tat_skills/proc/get_step_cost(skill_type, target_level)
	return max(1, target_level - owner_build.traits.get_skill_cost_discount(skill_type))

/datum/tat_skills/proc/get_level_cost(skill_type, level)
	. = 0
	for(var/i in 1 to level)
		. += get_step_cost(skill_type, i)

/datum/tat_skills/proc/get_spent_points(domain)
	. = 0
	for(var/skill_type in invested)
		if(tat_get_skill_domain(skill_type) == domain)
			. += get_level_cost(skill_type, invested[skill_type])

/datum/tat_skills/proc/get_total_spent_points()
	. = 0
	for(var/domain in domain_points)
		. += get_spent_points(domain)

/datum/tat_skills/proc/get_remaining_points(domain)
	return get_total_maximum(domain) - get_spent_points(domain)

/datum/tat_skills/proc/get_expert_bonus()
	if(owner_build.has_trait(TAT_TRAIT_WARRIOR_EXPERT))
		return TAT_TRAIT_WARRIOR_EXPERT_COMBAT_POINTS
	return 0

/datum/tat_skills/proc/get_expert_spent()
	. = 0
	for(var/skill_type in invested)
		if(!ispath(skill_type, /datum/skill/combat) || is_ranged_skill(skill_type))
			continue
		var/expert_step = TAT_SKILL_COMBAT_CAP_TRAIT_EXPERT - get_raw_bonus_value(skill_type)
		if(expert_step >= 1 && expert_step <= invested[skill_type])
			. += get_step_cost(skill_type, expert_step)

/datum/tat_skills/proc/is_domain_budget_valid(domain)
	var/remaining = get_remaining_points(domain)
	if(domain == TAT_SKILL_DOMAIN_COMBAT)
		remaining += min(0, get_expert_spent() - get_expert_bonus())
	return remaining >= 0

/datum/tat_skills/proc/is_budget_valid()
	for(var/domain in domain_points)
		if(!is_domain_budget_valid(domain))
			return FALSE
	return TRUE

/datum/tat_skills/proc/set_invested_value(skill_type, value)
	var/domain = tat_get_skill_domain(skill_type)
	if(!domain)
		return FALSE
	var/old_value = get_invested_value(skill_type)
	value = clamp(value, 0, get_maximum(skill_type) - get_bonus_value(skill_type))
	invested[skill_type] = value
	if(value > old_value && !is_domain_budget_valid(domain))
		invested[skill_type] = old_value
		return FALSE
	return TRUE

/datum/tat_skills/proc/get_next_cost(skill_type)
	var/old_value = get_invested_value(skill_type)
	if(!set_invested_value(skill_type, old_value + 1))
		return 0
	if(get_invested_value(skill_type) > old_value)
		. = get_step_cost(skill_type, old_value + 1)
	else
		. = 0
	invested[skill_type] = old_value

/datum/tat_skills/proc/sanitize_domain(domain)
	while(!is_domain_budget_valid(domain))
		var/reduced = FALSE
		for(var/skill_type in invested)
			if(tat_get_skill_domain(skill_type) != domain || invested[skill_type] <= 0)
				continue
			invested[skill_type]--
			reduced = TRUE
			if(is_domain_budget_valid(domain))
				return
		if(!reduced)
			return

/datum/tat_skills/proc/sanitize()
	sanitize_domain_points()
	for(var/skill_type in invested)
		invested[skill_type] = min(invested[skill_type], get_maximum(skill_type))
	for(var/domain in domain_points)
		sanitize_domain(domain)

/datum/tat_skills/proc/apply_to_human(mob/living/carbon/human/H)
	for(var/skill_type in TAT_SKILLS_ALL)
		var/level = get_total_value(skill_type)
		if(level > 0)
			H.adjust_skillrank_up_to(skill_type, level, TRUE)

/datum/tat_skills/proc/export_to_list()
	var/list/exported_skills = list()
	for(var/skill_type in invested)
		if(invested[skill_type])
			exported_skills["[skill_type]"] = invested[skill_type]
	return list(
		"invested" = exported_skills,
		"domain_points" = domain_points.Copy(),
		"converted_role_points" = converted_role_points.Copy(),
		"conversion_pool" = conversion_pool,
	)

/datum/tat_skills/proc/import_from_list(list/data)
	if(!islist(data))
		return
	var/list/imported_points = data["domain_points"]
	var/list/imported_role_points = data["converted_role_points"]
	if(islist(imported_points) && islist(imported_role_points))
		for(var/domain in domain_points)
			domain_points[domain] = tat_parse_number(imported_points[domain], 0, 100)
			converted_role_points[domain] = tat_parse_number(imported_role_points[domain], 0, 100)
		conversion_pool = tat_parse_number(data["conversion_pool"], 0, 100)

	var/list/imported_skills = data["invested"]
	if(!islist(imported_skills))
		return
	for(var/raw_path in imported_skills)
		var/skill_type = text2path("[raw_path]")
		if(tat_get_skill_domain(skill_type))
			invested[skill_type] = tat_parse_number(imported_skills[raw_path], 0, TAT_SKILL_NONCOMBAT_CAP_ABSOLUTE)
