/datum/preferences
	var/datum/tat_build/tat_build

/datum/tat_build
	var/datum/preferences/owner_preferences
	var/datum/tat_stats/stats
	var/datum/tat_items/items
	var/datum/tat_traits/traits
	var/datum/tat_skills/skills
	var/datum/tat_directions/directions
	var/list/tat_slots = list()
	var/active_tat_slot = 1
	var/dirty = FALSE
	var/last_exported_json
	var/last_json_error
	var/last_json_notice

/datum/tat_build/New(datum/preferences/P)
	. = ..()
	owner_preferences = P
	stats = new(src)
	items = new(src)
	traits = new(src)
	skills = new(src)
	directions = new(src)
	load_tat_slots(null)

/datum/tat_build/Destroy()
	owner_preferences = null
	QDEL_NULL(stats)
	QDEL_NULL(items)
	QDEL_NULL(traits)
	QDEL_NULL(skills)
	QDEL_NULL(directions)
	return ..()

/proc/tat_parse_number(value, minimum, maximum)
	value = text2num("[value]")
	if(!isnum(value) || isnan(value))
		return minimum
	return clamp(round(value), minimum, maximum)

/datum/tat_build/proc/reset()
	traits.reset()
	directions.reset()
	stats.reset()
	skills.reset()
	items.reset()

/datum/tat_build/proc/get_active_virtues()
	var/list/virtues = list()
	if(owner_preferences.virtue)
		virtues += owner_preferences.virtue
	if(owner_preferences.virtuetwo && owner_preferences.statpack?.virtuous)
		virtues |= owner_preferences.virtuetwo
	return virtues

/datum/tat_build/proc/has_trait(trait_id)
	return traits.has_trait(trait_id)

/datum/tat_build/proc/has_combat_training()
	return directions.foundation == TAT_FOUNDATION_WANDERER || has_trait(TAT_TRAIT_WEAPON_TRAINING)

/datum/tat_build/proc/get_bonus_stat_points()
	. = traits.get_bonus_stat_points()
	switch(directions.role_choice)
		if(TAT_ROLE_CHOICE_ADVENTURER)
			. += TAT_BUILD_STAT_BONUS_ADVENTURER
		if(TAT_ROLE_CHOICE_WRETCH)
			. += TAT_BUILD_STAT_BONUS_WANTED

/datum/tat_build/proc/get_bonus_item_points()
	. = traits.get_bonus_item_points()
	if(directions.role_choice == TAT_ROLE_CHOICE_WRETCH)
		. += TAT_BUILD_ITEM_BONUS_WANTED

/datum/tat_build/proc/get_role_skill_domain_points(domain)
	var/list/role_points = GLOB.tat_role_skill_domain_points[directions.role_choice]
	return role_points[domain] || 0

/datum/tat_build/proc/get_validation_issues()
	var/list/issues = list()
	if(directions.get_remaining_points() < 0)
		issues += "Spent too many direction points."
	if(stats.get_remaining_points() < 0)
		issues += "Spent too many stat points."
	if(!skills.is_budget_valid())
		issues += "Spent too many skill points."
	if(items.get_remaining_points() < 0)
		issues += "Spent too many item points."
	return issues

/datum/tat_build/proc/sanitize()
	do
		directions.sanitize()
	while(traits.sanitize())
	stats.sanitize()
	skills.sanitize()
	items.sanitize()

/datum/tat_build/proc/export_to_list()
	return list(
		"version" = 1,
		"stats" = stats.values.Copy(),
		"skills" = skills.export_to_list(),
		"traits" = traits.selected.Copy(),
		"directions" = directions.export_to_list(),
		"items" = items.export_to_list(),
	)

/datum/tat_build/proc/import_from_list(list/data)
	reset()
	if(islist(data))
		directions.import_from_list(data["directions"])
		traits.import_from_list(data["traits"])
		stats.import_from_list(data["stats"])
		skills.import_from_list(data["skills"])
		items.import_from_list(data["items"])
	sanitize()

/datum/tat_build/proc/create_snapshot()
	var/datum/tat_build/snapshot = new(owner_preferences)
	snapshot.import_from_list(export_to_list())
	snapshot.rename_tat_slot(snapshot.active_tat_slot, get_active_tat_slot_name())
	return snapshot

/datum/tat_build/proc/get_active_tat_slot_name()
	return tat_slots[active_tat_slot]["name"]

/datum/tat_build/proc/save_active_tat_slot()
	var/list/slot = tat_slots[active_tat_slot]
	slot["build_data"] = export_to_list()
	slot["summary"] = list(
		"stats" = stats.get_spent_points(),
		"skills" = skills.get_total_spent_points(),
		"traits" = directions.get_total_spent_trait_points(),
		"items" = items.get_spent_points(),
	)
	dirty = FALSE

/datum/tat_build/proc/load_active_tat_slot()
	import_from_list(tat_slots[active_tat_slot]["build_data"])
	dirty = FALSE

/datum/tat_build/proc/activate_tat_slot(slot_id)
	if(dirty)
		save_active_tat_slot()
	active_tat_slot = slot_id
	load_active_tat_slot()

/datum/tat_build/proc/rename_tat_slot(slot_id, new_name)
	new_name = trim(copytext("[new_name]", 1, TAT_NAME_LENGTH))
	if(length(new_name))
		tat_slots[slot_id]["name"] = new_name

/datum/tat_build/proc/export_tat_slots()
	if(dirty)
		save_active_tat_slot()
	return list(
		"tat_slots" = tat_slots,
		"active_tat_slot" = active_tat_slot,
	)

/datum/tat_build/proc/load_tat_slots(list/data)
	var/list/saved_slots
	if(islist(data))
		saved_slots = data["tat_slots"]
		active_tat_slot = tat_parse_number(data["active_tat_slot"], 1, TAT_SLOT_COUNT)
	else
		active_tat_slot = 1

	tat_slots = list()
	for(var/slot_id in 1 to TAT_SLOT_COUNT)
		var/list/slot = list("name" = "Slot [slot_id]")
		tat_slots += list(slot)
		if(slot_id > length(saved_slots))
			continue
		var/list/saved_slot = saved_slots[slot_id]
		if(!islist(saved_slot))
			continue
		rename_tat_slot(slot_id, saved_slot["name"])
		slot["build_data"] = saved_slot["build_data"]
		slot["summary"] = saved_slot["summary"]
	load_active_tat_slot()

/datum/tat_build/proc/export_to_json()
	last_json_error = null
	last_exported_json = json_encode(export_to_list())
	last_json_notice = "Build exported."

/datum/tat_build/proc/import_from_json(raw)
	last_json_error = null
	last_json_notice = null

	var/list/data
	try
		data = json_decode(raw)
	catch
		last_json_error = "Invalid JSON."
		return FALSE

	if(!islist(data))
		last_json_error = "JSON root must be an object."
		return FALSE
	if(data["version"] != 1)
		last_json_error = "Unsupported TAT build JSON version."
		return FALSE

	import_from_list(data)
	last_json_notice = "Build imported."
	return TRUE

/datum/tat_build/proc/grant_spell(mob/living/carbon/human/H, spell_type)
	if(!H.mind.has_spell(spell_type))
		H.mind.AddSpell(new spell_type)

/datum/tat_build/proc/apply_pre_client_to_human(mob/living/carbon/human/H)
	traits.apply_instant_to_human(H)
	items.apply_to_human(H)

/datum/tat_build/proc/apply_post_client_to_human(mob/living/carbon/human/H)
	var/list/snapshot = H.snapshot_build()
	stats.apply_to_human(H)
	skills.apply_to_human(H)
	H.record_build_changes(BUILD_SOURCE_JOB, snapshot)
	traits.apply_deferred_to_human(H)
