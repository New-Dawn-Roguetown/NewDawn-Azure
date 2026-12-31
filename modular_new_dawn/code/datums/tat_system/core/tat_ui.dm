/datum/tat_build/proc/build_ui_skill_entries()
	if(length(GLOB.tat_skill_entry_cache))
		return GLOB.tat_skill_entry_cache

	for(var/skill_type in TAT_SKILLS_ALL)
		var/datum/skill/skill = new skill_type
		GLOB.tat_skill_entry_cache["[skill_type]"] = list(
			"name" = skill.name,
			"desc" = skill.desc,
			"category" = tat_get_skill_domain(skill_type),
			"is_combat" = ispath(skill_type, /datum/skill/combat),
		)
		qdel(skill)
	return GLOB.tat_skill_entry_cache

/datum/tat_build/proc/build_ui_stats()
	var/list/result = list()
	for(var/stat_id in GLOB.tat_available_stats)
		result[stat_id] = stats.get_value(stat_id)
	return result

/datum/tat_build/proc/build_ui_skills()
	var/list/result = list()
	for(var/skill_type in TAT_SKILLS_ALL)
		result["[skill_type]"] = list(
			"level" = skills.get_total_value(skill_type),
			"cap" = skills.get_maximum(skill_type),
			"next_cost" = skills.get_next_cost(skill_type),
			"bonus" = skills.get_bonus_value(skill_type),
			"invested" = skills.get_invested_value(skill_type),
		)
	return result

/datum/tat_build/proc/build_ui_skill_domains()
	var/list/result = list()
	for(var/domain in skills.domain_points)
		result[domain] = list(
			"total" = skills.get_total_maximum(domain),
			"remaining" = skills.get_remaining_points(domain),
			"base" = skills.get_base_domain_points(domain),
			"trait" = traits.get_bonus_skill_domain_points(domain),
			"converted" = skills.get_converted_domain_points(domain),
			"can_give" = skills.can_give_domain_points(domain, 1),
			"can_take" = skills.can_take_domain_points(domain, 1),
		)

	var/list/combat = result[TAT_SKILL_DOMAIN_COMBAT]
	var/expert_points = skills.get_expert_bonus()
	var/expert_spent = min(expert_points, skills.get_expert_spent())
	combat["trait"] -= expert_points
	combat["expert"] = expert_points
	combat["expert_remaining"] = expert_points - expert_spent
	combat["normal_total"] = combat["total"] - expert_points
	combat["normal_remaining"] = combat["remaining"] - expert_points + expert_spent
	return result

/datum/tat_build/proc/build_ui_trait_entries()
	var/list/result = list()
	var/list/external_traits = traits.get_external_traits()
	for(var/trait_id in GLOB.tat_available_traits)
		var/list/rule = directions.get_trait_rule(trait_id)
		if(!rule)
			continue
		var/list/entry = traits.get_entry(trait_id)
		result[trait_id] = list(
			"name" = entry["name"],
			"desc" = entry["desc"],
			"external" = !!external_traits[trait_id],
			"can_add" = traits.can_add_trait(trait_id),
			"direction" = rule["direction"],
			"direction_cost" = directions.get_trait_cost(trait_id),
			"direction_tier" = rule["tier"],
			"direction_requirement_map" = rule["requirements"],
			"direction_requirements" = directions.get_trait_requirement_text(trait_id),
			"direction_locked_reason" = directions.get_trait_block_reason(trait_id),
			"direction_point_bonus" = traits.get_negative_trait_bonus(trait_id),
		)
	return result

/datum/tat_build/proc/build_ui_items_state()
	var/list/result = list()
	for(var/item_path in GLOB.tat_available_items)
		var/amount = items.get_paid_amount(item_path)
		var/maximum = items.get_maximum(item_path)
		result["[item_path]"] = list(
			"amount" = amount,
			"unlocked" = items.can_use_item_entry(items.get_entry(item_path)),
			"can_add" = amount < maximum,
			"cost" = items.get_cost(item_path),
		)
	return result

/datum/tat_build/proc/build_ui_loadout()
	var/list/result = list()
	for(var/item_path in items.get_all_item_paths())
		var/list/loadout = items.get_loadout(item_path)
		var/list/icon_payload = items.build_loadout_item_icon_payload(item_path)
		result["[item_path]"] = list(
			"amount" = items.get_amount(item_path),
			"bag" = loadout["bag"],
			"stash" = loadout["stash"],
			"slots" = loadout["slots"],
			"valid_slots" = items.get_valid_loadout_ui_slots_for_item(item_path),
			"sources" = items.get_source_counts_for_ui(item_path),
			"icon" = icon_payload?["icon"],
			"icon_state" = icon_payload?["icon_state"],
		)
	return result

/datum/tat_build/proc/build_ui_tat_slots()
	var/list/result = list()
	for(var/slot_id in 1 to TAT_SLOT_COUNT)
		var/list/slot = tat_slots[slot_id]
		var/role_choice = slot["build_data"]?["directions"]?["role_choice"] || TAT_ROLE_CHOICE_TOWNER
		result += list(list(
			"id" = slot_id,
			"name" = slot["name"],
			"active" = active_tat_slot == slot_id,
			"role_text" = GLOB.tat_role_choice_names[role_choice],
			"summary" = slot["summary"],
		))
	return result

/datum/tat_build/ui_state(mob/user)
	return GLOB.always_state

/datum/tat_build/ui_interact(mob/user, datum/tgui/ui)
	sanitize()
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "TATBuild")
		ui.set_autoupdate(FALSE)
		ui.open()

/datum/tat_build/ui_static_data(mob/user)
	warm_tat_item_catalog()
	return list(
		"available_stats" = GLOB.tat_available_stats,
		"available_skills" = build_ui_skill_entries(),
		"available_items" = GLOB.tat_item_catalog_cache,
	)

/datum/tat_build/ui_data(mob/user)
	var/list/validation_issues = get_validation_issues()
	return list(
		"stats" = build_ui_stats(),
		"points_stats" = stats.get_total_maximum(),
		"points_stats_remaining" = stats.get_remaining_points(),
		"skills" = build_ui_skills(),
		"skill_domains" = build_ui_skill_domains(),
		"skill_conversion_pool" = skills.conversion_pool,
		"traits" = traits.selected,
		"available_traits" = build_ui_trait_entries(),
		"directions" = directions.build_ui_state(),
		"items_state" = build_ui_items_state(),
		"loadout" = build_ui_loadout(),
		"points_items" = items.get_total_maximum(),
		"points_items_remaining" = items.get_remaining_points(),
		"tat_slots" = build_ui_tat_slots(),
		"active_tat_slot" = active_tat_slot,
		"can_save" = !length(validation_issues),
		"validation_issues" = validation_issues,
		"build_json" = last_exported_json,
		"last_json_error" = last_json_error,
		"last_json_notice" = last_json_notice,
		"dirty" = dirty,
	)

/datum/tat_build/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return

	switch(action)
		if("save")
			if(length(get_validation_issues()))
				return FALSE
			save_active_tat_slot()
			return TRUE
		if("activate_tat_slot")
			activate_tat_slot(tat_parse_number(params["slot_id"], 1, TAT_SLOT_COUNT))
			return TRUE
		if("rename_tat_slot")
			rename_tat_slot(tat_parse_number(params["slot_id"], 1, TAT_SLOT_COUNT), params["name"])
			return TRUE
		if("export_json")
			export_to_json()
			return TRUE
		if("import_json")
			if(import_from_json(params["json"]))
				dirty = TRUE
			return TRUE

	if(!edit_build(action, params, ui.user))
		return FALSE
	sanitize()
	dirty = TRUE
	return TRUE

/datum/tat_build/proc/edit_build(action, list/params, mob/user)
	var/amount = tat_parse_number(params["amount"], 1, 100)
	var/path = text2path("[params["path"]]")
	var/id = "[params["id"]]"
	switch(action)
		if("add_stat")
			return stats.set_value(id, stats.get_value(id) + amount)
		if("remove_stat")
			return stats.set_value(id, stats.get_value(id) - amount)
		if("add_skill")
			return skills.set_invested_value(path, skills.get_invested_value(path) + amount)
		if("remove_skill")
			return skills.set_invested_value(path, skills.get_invested_value(path) - amount)
		if("give_skill_domain_points")
			return skills.give_domain_points(params["domain"], amount)
		if("take_skill_domain_points")
			return skills.take_domain_points(params["domain"], amount)
		if("add_trait")
			return traits.add_trait(id)
		if("remove_trait")
			return traits.remove_trait(id)
		if("set_direction_foundation")
			return directions.set_foundation(params["foundation"])
		if("set_direction_role_choice")
			return directions.set_role_choice(params["role_choice"])
		if("add_direction_point")
			return directions.change_points(params["direction"], amount)
		if("remove_direction_point")
			return directions.change_points(params["direction"], -amount)
		if("add_item")
			return items.set_amount(path, items.get_paid_amount(path) + amount)
		if("remove_item")
			return items.set_amount(path, items.get_paid_amount(path) - amount)
		if("move_item_to_bag")
			return items.move_item_to_bag(path, amount)
		if("move_item_to_stash")
			return items.move_item_to_stash(path, amount)
		if("paint_loadout_item")
			return items.paint_loadout_item(path, user)
		if("assign_item_to_loadout_slot")
			return items.assign_item_to_loadout_slot(path, params["slot_id"])
		if("clear_loadout_slot")
			return items.clear_loadout_slot(params["slot_id"])
		if("reset_all")
			reset()
			return TRUE
		if("reset_stats")
			stats.reset()
			return TRUE
		if("reset_skills")
			skills.reset()
			return TRUE
		if("reset_traits")
			traits.reset()
			return TRUE
		if("reset_directions")
			directions.reset()
			return TRUE
		if("reset_items")
			items.reset()
			return TRUE
	return FALSE
