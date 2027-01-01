#define LOADOUT_ITEM_LIMIT 10

/datum/loadout_item/New()
	. = ..()
	cost = 1
	triumph_cost = null
	donoritem = FALSE
	donator_unlocked = FALSE
	ckeywhitelist = null
	if(path && !sub_category)
		assign_category()

/datum/loadout_item/fancycoat
	name = "Fancy Coat, Poncho"

/datum/loadout_menu/max_points()
	return LOADOUT_ITEM_LIMIT

/datum/loadout_menu/can_use_item(datum/loadout_item/LI)
	. = ..()
	if(!.)
		return FALSE
	return canonical_loadout_name(LI.name) == LI.name

/datum/loadout_menu/ui_static_data(mob/user)
	var/list/data = ..()
	for(var/list/entry as anything in data["items"])
		var/datum/loadout_item/loadout_item = GLOB.loadout_items_by_name[entry["name"]]
		entry["display_name"] = loadout_display_name(loadout_item.name)
		entry["sub_category"] = loadout_item.sub_category
	return data

/proc/canonical_loadout_name(item_name)
	var/static/list/canonical_names
	if(!canonical_names)
		canonical_names = list()
		var/list/name_by_path = list()
		for(var/listed_name in GLOB.loadout_items_by_name)
			var/datum/loadout_item/loadout_item = GLOB.loadout_items_by_name[listed_name]
			if(!loadout_item.path)
				continue
			if(!name_by_path[loadout_item.path])
				name_by_path[loadout_item.path] = listed_name
			canonical_names[listed_name] = name_by_path[loadout_item.path]
	return canonical_names[item_name] || item_name

/proc/canonical_loadout_list(list/items)
	var/list/result = list()
	for(var/item_name in items)
		var/canonical_name = canonical_loadout_name(item_name)
		if(!(canonical_name in result))
			result[canonical_name] = items[item_name]
	return result

/proc/strip_loadout_prefix(item_name)
	var/static/regex/reward_prefix = regex(@"^(Gift|Donator \w+|Dontaor Kit|Triumph Kit|Transmutation Kit|Elixir)( - |, )(Kit, |Regional, )?", "i")
	return reward_prefix.Replace(item_name, "")

/proc/loadout_display_name(item_name)
	var/static/list/display_names
	if(!display_names)
		display_names = list()
		var/list/times_used = list()
		for(var/listed_name in GLOB.loadout_items_by_name)
			if(canonical_loadout_name(listed_name) == listed_name)
				times_used[strip_loadout_prefix(listed_name)]++
		var/list/taken_names = list()
		for(var/listed_name in GLOB.loadout_items_by_name)
			if(canonical_loadout_name(listed_name) != listed_name)
				continue
			var/datum/loadout_item/loadout_item = GLOB.loadout_items_by_name[listed_name]
			var/short_name = strip_loadout_prefix(listed_name)
			if(times_used[short_name] > 1 && ispath(loadout_item.path, /obj/item/enchantingkit))
				short_name += " (Kit)"
			var/unique_name = short_name
			var/copy_number = 1
			while(taken_names[unique_name])
				copy_number++
				unique_name = "[short_name] ([copy_number])"
			taken_names[unique_name] = TRUE
			display_names[listed_name] = unique_name
	return display_names[item_name] || item_name

/datum/preferences/_load_gear_list(savefile/S)
	. = ..()
	gear_list = canonical_loadout_list(gear_list)
	if(length(gear_list) > LOADOUT_ITEM_LIMIT)
		gear_list.Cut(LOADOUT_ITEM_LIMIT + 1)

/datum/preferences/load_loadout_library()
	var/list/library = ..()
	for(var/list/entry in library)
		entry["items"] = canonical_loadout_list(entry["items"])
	return library

#undef LOADOUT_ITEM_LIMIT
