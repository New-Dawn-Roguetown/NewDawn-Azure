#define LOADOUT_STASH_SUFFIX " (Loadout)"

/datum/mind
	var/list/loadout_stash = list()

/datum/mind/proc/stash_loadout(datum/preferences/prefs, mob/living/carbon/human/character)
	for(var/item_name in prefs.gear_list)
		var/datum/loadout_item/loadout_item = GLOB.loadout_items_by_name[item_name]
		if(!loadout_item?.path)
			continue
		if(character.tat_consume_loadout_item(loadout_item))
			continue
		var/stash_key = "[loadout_display_name(item_name)][LOADOUT_STASH_SUFFIX]"
		special_items[stash_key] = loadout_item.path
		special_items_metadata[stash_key] = prefs.gear_list[item_name]
		loadout_stash[stash_key] = loadout_item

/datum/mind/proc/finish_loadout_item(stash_key, obj/item/item)
	var/datum/loadout_item/loadout_item = loadout_stash[stash_key]
	if(!loadout_item)
		return
	loadout_stash -= stash_key
	if(!loadout_item.keep_loadout_stats)
		item.apply_loadout_reproduction()

#undef LOADOUT_STASH_SUFFIX
