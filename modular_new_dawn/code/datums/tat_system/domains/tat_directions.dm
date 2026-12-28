/datum/tat_directions
	var/datum/tat_build/owner_build
	var/foundation = TAT_FOUNDATION_SETTLED
	var/role_choice = TAT_ROLE_CHOICE_TOWNER
	var/list/points = list()

/datum/tat_directions/New(datum/tat_build/B)
	. = ..()
	owner_build = B
	reset()

/datum/tat_directions/Destroy()
	owner_build = null
	return ..()

/datum/tat_directions/proc/reset()
	foundation = TAT_FOUNDATION_SETTLED
	role_choice = TAT_ROLE_CHOICE_TOWNER
	points = list()
	for(var/direction in TAT_DIRECTION_ORDER)
		points[direction] = 0

/datum/tat_directions/proc/set_foundation(value)
	if(!(value in GLOB.tat_foundation_role_choices))
		return FALSE
	var/list/choices = GLOB.tat_foundation_role_choices[value]
	foundation = value
	if(!(role_choice in choices))
		role_choice = choices[1]
	return TRUE

/datum/tat_directions/proc/set_role_choice(value)
	if(!(value in GLOB.tat_foundation_role_choices[foundation]))
		return FALSE
	role_choice = value
	return TRUE

/datum/tat_directions/proc/get_role_direction_points(direction)
	if(direction != TAT_DIRECTION_SKILLS)
		return 0
	switch(role_choice)
		if(TAT_ROLE_CHOICE_TOWNER)
			return 2
		if(TAT_ROLE_CHOICE_TRADER)
			return 1
	return 0

/datum/tat_directions/proc/get_points(direction)
	return points[direction] + get_role_direction_points(direction)

/datum/tat_directions/proc/has_hunter_discount(direction)
	switch(direction)
		if(TAT_DIRECTION_COMBAT)
			return owner_build.has_trait(TAT_TRAIT_HUNTER_BEATER)
		if(TAT_DIRECTION_RANGED)
			return owner_build.has_trait(TAT_TRAIT_HUNTER_SHOOTER)
	return FALSE

/datum/tat_directions/proc/get_triangular_cost(value)
	return value * (value + 1) / 2

/datum/tat_directions/proc/get_hunter_cost(value)
	. = 0
	for(var/i in 1 to value)
		. += max(1, i - 1)

/datum/tat_directions/proc/get_direction_spent_points()
	var/total = 0
	var/battle_points = 0
	for(var/direction in points)
		if(role_choice != TAT_ROLE_CHOICE_TOWNER || !(direction in TAT_TOWNER_BATTLE_DIRECTIONS))
			total += points[direction]
		else if(has_hunter_discount(direction))
			total += get_hunter_cost(points[direction])
		else
			battle_points += points[direction]
	return total + get_triangular_cost(battle_points)

/datum/tat_directions/proc/get_spent_points()
	return get_direction_spent_points() + get_spent_trait_points(TAT_DIRECTION_ORDINARY)

/datum/tat_directions/proc/get_next_point_cost(direction)
	var/current_cost = get_direction_spent_points()
	points[direction]++
	. = get_direction_spent_points() - current_cost
	points[direction]--

/datum/tat_directions/proc/get_total_points()
	. = TAT_DIRECTION_POINTS + owner_build.traits.get_bonus_direction_points()
	if(foundation == TAT_FOUNDATION_WANDERER)
		. += TAT_WANDERER_DIRECTION_POINTS

/datum/tat_directions/proc/get_remaining_points()
	return get_total_points() - get_spent_points()

/datum/tat_directions/proc/change_points(direction, amount)
	if(!(direction in points))
		return FALSE
	var/old_value = points[direction]
	points[direction] = max(0, old_value + amount)
	if(amount > 0 && get_remaining_points() < 0)
		points[direction] = old_value
		return FALSE
	return TRUE

/datum/tat_directions/proc/get_trait_rule(trait_id)
	return GLOB.tat_direction_trait_rules[trait_id]

/datum/tat_directions/proc/get_trait_direction(trait_id)
	return get_trait_rule(trait_id)["direction"]

/datum/tat_directions/proc/is_handicraft_trait(trait_id)
	return trait_id == TAT_TRAIT_MASTER_OF_CRAFTING || trait_id == TAT_TRAIT_STRAYING_SOUL

/datum/tat_directions/proc/get_handicraft_trait_cost(trait_id)
	switch(role_choice)
		if(TAT_ROLE_CHOICE_TRADER)
			return 1
		if(TAT_ROLE_CHOICE_TOWNER)
			for(var/selected_id in owner_build.traits.selected)
				if(is_handicraft_trait(selected_id))
					return selected_id == trait_id ? 0 : 2
			return 0
	return 2

/datum/tat_directions/proc/get_trait_cost(trait_id)
	if(is_handicraft_trait(trait_id))
		return get_handicraft_trait_cost(trait_id)
	if(trait_id == TRAIT_OUTDOORSMAN && role_choice == TAT_ROLE_CHOICE_TOWNER)
		return 1
	return max(0, owner_build.traits.get_base_cost(trait_id))

/datum/tat_directions/proc/get_spent_trait_points(direction)
	. = 0
	for(var/trait_id in owner_build.traits.selected)
		if(get_trait_direction(trait_id) == direction)
			. += get_trait_cost(trait_id)

/datum/tat_directions/proc/get_total_spent_trait_points()
	. = 0
	for(var/trait_id in owner_build.traits.selected)
		. += get_trait_cost(trait_id)

/datum/tat_directions/proc/get_remaining_trait_points(direction)
	if(direction == TAT_DIRECTION_ORDINARY)
		return get_remaining_points()
	return get_points(direction) - get_spent_trait_points(direction)

/datum/tat_directions/proc/trait_requirements_met(trait_id)
	var/list/rule = get_trait_rule(trait_id)
	if(rule["direction"] == TAT_DIRECTION_ORDINARY)
		return TRUE
	var/list/requirements = rule["requirements"]
	for(var/direction in requirements)
		if(get_points(direction) < requirements[direction])
			return FALSE
	return TRUE

/datum/tat_directions/proc/get_trait_requirement_text(trait_id)
	var/list/rule = get_trait_rule(trait_id)
	if(rule["direction"] == TAT_DIRECTION_ORDINARY)
		return null
	var/list/requirements = rule["requirements"]
	var/list/parts = list()
	for(var/direction in requirements)
		parts += "[GLOB.tat_direction_names[direction]] [requirements[direction]]"
	return parts.Join(", ")

/datum/tat_directions/proc/get_trait_block_reason(trait_id)
	if(!trait_requirements_met(trait_id))
		return "Requires [get_trait_requirement_text(trait_id)]."
	var/direction = get_trait_direction(trait_id)
	if(get_remaining_trait_points(direction) >= get_trait_cost(trait_id))
		return null
	if(direction == TAT_DIRECTION_ORDINARY)
		return "Not enough unspent direction points."
	return "Not enough unspent [GLOB.tat_direction_names[direction]] direction points."

/datum/tat_directions/proc/sanitize()
	var/list/order = TAT_DIRECTION_ORDER
	for(var/i in length(order) to 1 step -1)
		while(points[order[i]] > 0 && get_remaining_points() < 0)
			points[order[i]]--

/datum/tat_directions/proc/export_to_list()
	return list(
		"foundation" = foundation,
		"role_choice" = role_choice,
		"points" = points.Copy(),
	)

/datum/tat_directions/proc/import_from_list(list/data)
	if(!islist(data))
		return
	set_foundation(data["foundation"])
	set_role_choice(data["role_choice"])
	var/list/imported_points = data["points"]
	if(!islist(imported_points))
		return
	for(var/direction in points)
		points[direction] = tat_parse_number(imported_points[direction], 0, 100)

/datum/tat_directions/proc/build_ui_state()
	var/list/direction_states = list()
	for(var/direction in points)
		direction_states[direction] = list(
			"name" = GLOB.tat_direction_names[direction],
			"points" = get_points(direction),
			"spent" = get_spent_trait_points(direction),
			"remaining" = get_remaining_trait_points(direction),
			"next_cost" = get_next_point_cost(direction),
		)
	return list(
		"foundation" = foundation,
		"role_choice" = role_choice,
		"points_total" = get_total_points(),
		"points_spent" = get_spent_points(),
		"points_remaining" = get_remaining_points(),
		"directions" = direction_states,
		"foundation_names" = GLOB.tat_foundation_names,
		"foundation_role_choices" = GLOB.tat_foundation_role_choices,
		"role_choice_names" = GLOB.tat_role_choice_names,
		"direction_order" = TAT_DIRECTION_ORDER,
	)
