/datum/tat_stats
	var/datum/tat_build/owner_build
	var/list/values = list()

/datum/tat_stats/New(datum/tat_build/B)
	. = ..()
	owner_build = B

/datum/tat_stats/Destroy()
	owner_build = null
	return ..()

/datum/tat_stats/proc/reset()
	values = list()

/datum/tat_stats/proc/get_entry(stat_id)
	return GLOB.tat_available_stats[stat_id]

/datum/tat_stats/proc/get_value(stat_id)
	if(stat_id in values)
		return values[stat_id]
	return get_entry(stat_id)?["base"]

/datum/tat_stats/proc/get_value_cost(stat_id, value)
	var/list/entry = get_entry(stat_id)
	return (max(value, entry["min"]) - entry["base"]) * entry["cost"]

/datum/tat_stats/proc/get_total_maximum()
	return TAT_BASIC_STAT_POINTS + owner_build.get_bonus_stat_points()

/datum/tat_stats/proc/get_spent_points()
	. = 0
	for(var/stat_id in values)
		. += get_value_cost(stat_id, values[stat_id])

/datum/tat_stats/proc/get_remaining_points()
	return get_total_maximum() - get_spent_points()

/datum/tat_stats/proc/set_value(stat_id, value)
	var/list/entry = get_entry(stat_id)
	if(!entry)
		return FALSE
	var/old_value = get_value(stat_id)
	value = clamp(value, TAT_STAT_HARD_MINIMUM, entry["max"])
	if(value > old_value && get_value_cost(stat_id, value) - get_value_cost(stat_id, old_value) > get_remaining_points())
		return FALSE
	values[stat_id] = value
	return TRUE

/datum/tat_stats/proc/sanitize()
	while(get_remaining_points() < 0)
		var/reduced = FALSE
		for(var/stat_id in values)
			if(values[stat_id] <= get_entry(stat_id)["base"])
				continue
			values[stat_id]--
			reduced = TRUE
			if(get_remaining_points() >= 0)
				return
		if(!reduced)
			return

/datum/tat_stats/proc/apply_to_human(mob/living/carbon/human/H)
	for(var/stat_id in values)
		H.change_stat(stat_id, values[stat_id] - get_entry(stat_id)["base"])

/datum/tat_stats/proc/import_from_list(list/data)
	if(!islist(data))
		return
	for(var/stat_id in GLOB.tat_available_stats)
		var/list/entry = get_entry(stat_id)
		if(!isnull(data[stat_id]))
			values[stat_id] = tat_parse_number(data[stat_id], TAT_STAT_HARD_MINIMUM, entry["max"])
