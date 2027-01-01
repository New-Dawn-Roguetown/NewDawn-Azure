/datum/tat_items
	var/datum/tat_build/owner_build
	var/list/selected = list()
	var/list/item_loadout = list()
	var/list/item_grants = list()
	var/list/item_paint = list()
	var/base_points = 20

/datum/tat_items/New(datum/tat_build/B)
	. = ..()
	owner_build = B

/datum/tat_items/Destroy()
	owner_build = null
	return ..()

/mob/living/carbon/human
	var/list/tat_consumed_loadout

/mob/living/carbon/human/proc/tat_consume_loadout_item(datum/loadout_item/item)
	if(item.triumph_cost || !tat_consumed_loadout?[item.path])
		return FALSE
	tat_consumed_loadout[item.path]--
	return TRUE

/datum/mind
	var/list/tat_stash_keys = list()

/obj/item
	var/datum/loadout_item/tat_loadout_item

/datum/tat_items
	var/list/loadout_copies_left = list()

/datum/mind/proc/tat_lock_stash_item(key, obj/item/I)
	if(!(key in tat_stash_keys))
		return
	tat_stash_keys -= key
	I.AddComponent(/datum/component/unsellable, "was brought along as personal gear")

/datum/tat_items/proc/reset()
	selected = list()
	item_loadout = list()
	item_grants = list()
	item_paint = list()

/datum/tat_items/proc/get_entry(item_path)
	return GLOB.tat_available_items[item_path]

/datum/tat_items/proc/get_paid_amount(item_path)
	return selected[item_path] || 0

/datum/tat_items/proc/get_granted_amount(item_path, source)
	var/list/sources = item_grants[item_path]
	if(!sources)
		return 0
	if(source)
		return sources[source] || 0
	var/total = 0
	for(var/source_key in sources)
		total += sources[source_key]
	return total

/datum/tat_items/proc/get_amount(item_path)
	return get_paid_amount(item_path) + get_granted_amount(item_path)

/datum/tat_items/proc/get_all_item_paths()
	return selected | item_grants

/datum/tat_items/proc/get_source_counts_for_ui(item_path)
	var/list/result = list()
	var/paid = get_paid_amount(item_path)
	if(paid > 0)
		result[TAT_ITEM_SOURCE_PAID] = paid
	var/list/sources = item_grants[item_path]
	for(var/source_key in sources)
		result[source_key] = sources[source_key]
	return result

/datum/tat_items/proc/get_base_cost(item_path)
	var/list/entry = get_entry(item_path)
	return entry ? entry["cost"] : 0

/datum/tat_items/proc/has_armor_cost_discount(list/entry)
	if(!entry || entry["unlock_type"] != TAT_UNLOCK_TYPE_ARMOR_FAMILY)
		return FALSE

	switch(entry["unlock_key"])
		if(TAT_ARMOR_LEATHER)
			return owner_build.has_trait(TAT_TRAIT_LEATHER_SUPPLIER) && owner_build.directions.get_points(TAT_DIRECTION_SURVIVAL) >= 3
		if(TAT_ARMOR_MAIL)
			return owner_build.has_trait(TAT_TRAIT_MAIL_SUPPLIER) && owner_build.has_trait(TRAIT_MEDIUMARMOR)
		if(TAT_ARMOR_PLATE)
			return owner_build.has_trait(TAT_TRAIT_PLATE_SUPPLIER) && owner_build.has_trait(TRAIT_HEAVYARMOR)
	return FALSE

/datum/tat_items/proc/get_cost(item_path)
	var/cost = get_base_cost(item_path)
	if(cost > 0 && has_armor_cost_discount(get_entry(item_path)))
		return cost * 0.5
	return cost

/datum/tat_items/proc/get_total_maximum()
	return base_points + owner_build.get_bonus_item_points()

/datum/tat_items/proc/get_spent_points()
	var/total = 0
	for(var/item_path in selected)
		total += get_cost(item_path) * get_paid_amount(item_path)
	return total

/datum/tat_items/proc/get_remaining_points()
	return get_total_maximum() - get_spent_points()

/datum/tat_items/proc/can_use_item_entry(list/entry)
	if(entry["loadout_only"])
		return FALSE

	var/unlock_type = entry["unlock_type"]
	var/unlock_key = entry["unlock_key"]
	if(unlock_type == TAT_UNLOCK_TYPE_TRAIT)
		return owner_build.has_trait(unlock_key)

	var/supplier_trait = GLOB.tat_trait_item_unlock_rules[unlock_type]?[unlock_key]
	if(!supplier_trait || owner_build.has_trait(supplier_trait))
		return TRUE
	switch(unlock_key)
		if(TAT_ARMOR_MAIL)
			return owner_build.has_trait(TRAIT_MEDIUMARMOR) || owner_build.has_trait(TRAIT_HEAVYARMOR)
		if(TAT_ARMOR_PLATE)
			return owner_build.has_trait(TRAIT_HEAVYARMOR)
	return FALSE

/datum/tat_items/proc/get_maximum(item_path)
	if(!can_use_item_entry(get_entry(item_path)))
		return 0
	var/cost = get_cost(item_path)
	if(cost <= 0)
		return TAT_FREE_ITEM_MAXIMUM
	return max(0, floor(get_remaining_points() / cost + get_paid_amount(item_path)))

/datum/tat_items/proc/set_amount(item_path, amount)
	if(!get_entry(item_path))
		return FALSE
	var/old_paid = get_paid_amount(item_path)
	amount = clamp(round(amount), 0, get_maximum(item_path))
	if(amount <= 0)
		selected -= item_path
	else
		selected[item_path] = amount
	if(amount > old_paid)
		var/list/loadout = get_loadout(item_path)
		loadout["stash"] += amount - old_paid
	normalize_loadout(item_path)
	return TRUE

/datum/tat_items/proc/get_loadout(item_path)
	if(!item_loadout[item_path])
		item_loadout[item_path] = list("bag" = 0, "stash" = 0, "slots" = list())
	return item_loadout[item_path]

/datum/tat_items/proc/normalize_loadout(item_path)
	var/amount = get_amount(item_path)
	if(amount <= 0)
		item_loadout -= item_path
		item_paint -= item_path
		return

	var/list/loadout = get_loadout(item_path)
	var/list/slots = loadout["slots"]
	slots &= get_valid_loadout_ui_slots_for_item(item_path)
	if(length(slots) > amount)
		slots.Cut(amount + 1)

	var/loose_amount = amount - length(slots)
	loadout["bag"] = clamp(loadout["bag"], 0, loose_amount)
	loadout["stash"] = loose_amount - loadout["bag"]

/datum/tat_items/proc/set_item_grant_amount(item_path, source, amount)
	var/list/sources = item_grants[item_path]
	if(!sources)
		if(amount <= 0)
			return
		ensure_runtime_item_entry(item_path)
		sources = list()
		item_grants[item_path] = sources
	if(amount <= 0)
		sources -= source
	else
		sources[source] = amount
	if(!length(sources))
		item_grants -= item_path
	normalize_loadout(item_path)

/datum/tat_items/proc/build_trait_granted_item_amounts()
	var/list/result = list()
	if(owner_build.has_trait(TRAIT_RITUALIST))
		result[/obj/item/ritechalk] = 1
	if(owner_build.has_trait(TAT_TRAIT_MAGE_INITIATE))
		result[/obj/item/rogueweapon/spellbook] = 1
		result[/obj/item/chalk] = 1
	return result

/datum/tat_items/proc/build_loadout_granted_item_amounts()
	var/list/result = list()
	for(var/item_name in owner_build.owner_preferences?.gear_list)
		var/datum/loadout_item/item = GLOB.loadout_items_by_name[item_name]
		if(!item || item.triumph_cost)
			continue
		result[item.path]++
	return result

/datum/tat_items/proc/sync_grant_source(source, list/wanted)
	for(var/item_path in item_grants.Copy())
		if(!wanted[item_path])
			set_item_grant_amount(item_path, source, 0)
	for(var/item_path in wanted)
		set_item_grant_amount(item_path, source, wanted[item_path])

/datum/tat_items/proc/sync_external_grants()
	sync_grant_source(TAT_ITEM_SOURCE_TRAIT, build_trait_granted_item_amounts())
	sync_grant_source(TAT_ITEM_SOURCE_LOADOUT, build_loadout_granted_item_amounts())

/datum/tat_items/proc/infer_runtime_item_category(item_path)
	if(ispath(item_path, /obj/item/clothing) || ispath(item_path, /obj/item/storage/belt))
		return TAT_ITEM_CATEGORY_CLOTHING
	if(ispath(item_path, /obj/item/rogueweapon) || ispath(item_path, /obj/item/gun) || ispath(item_path, /obj/item/ammo_casing) || ispath(item_path, /obj/item/quiver))
		return TAT_ITEM_CATEGORY_WEAPON
	return "misc"

/datum/tat_items/proc/ensure_runtime_item_entry(obj/item/item_path)
	if(get_entry(item_path))
		return
	GLOB.tat_available_items[item_path] = list(
		"name" = initial(item_path.name),
		"cost" = 0,
		"category" = infer_runtime_item_category(item_path),
		"unlock_type" = null,
		"unlock_key" = null,
		"slot_group" = ispath(item_path, /obj/item/storage/belt) ? "belt" : "misc",
		"loadout_only" = TRUE,
	)
	if(GLOB.tat_item_icon_cache_ready)
		GLOB.tat_item_catalog_cache["[item_path]"] = build_tat_item_catalog_entry(item_path)

/datum/tat_items/proc/sanitize()
	sync_external_grants()
	for(var/item_path in selected.Copy())
		if(!can_use_item_entry(get_entry(item_path)))
			selected -= item_path
	for(var/item_path in selected.Copy())
		set_amount(item_path, get_paid_amount(item_path))
	for(var/item_path in item_loadout.Copy())
		normalize_loadout(item_path)

/datum/tat_items/proc/is_light_loadout_item(item_path, slot_group)
	return ispath(item_path, /obj/item/flashlight) || slot_group == "adventur' supply"

/datum/tat_items/proc/is_weapon_loadout_item(list/entry)
	if(entry["category"] == TAT_ITEM_CATEGORY_WEAPON)
		return TRUE
	return entry["slot_group"] == "artifact"

/datum/tat_items/proc/is_amulet_loadout_item(item_path, list/entry)
	if(entry["slot_group"] == "cross" || entry["slot_group"] == "amulet")
		return TRUE
	var/text = LOWER_TEXT("[item_path] [entry["name"]]")
	for(var/keyword in list("amulet", "talisman", "charm", "necklace", "cross"))
		if(findtext(text, keyword))
			return TRUE
	return FALSE

/datum/tat_items/proc/get_loadout_ui_slot_ids()
	var/static/list/slot_ids = list(
		"neck",
		"mask",
		"head",
		"mouth",
		"cloak",
		"armor",
		"suit",
		"belt",
		"legs",
		"boots",
		"wrists",
		"gloves",
		"ring",
		"shoulder_l",
		"shoulder_r",
		"belt_l",
		"belt_r",
		"hand_l",
		"hand_r",
	)
	return slot_ids

/datum/tat_items/proc/get_loadout_slot_equip_slot(slot_id)
	switch(slot_id)
		if("neck")
			return SLOT_NECK
		if("mask")
			return SLOT_WEAR_MASK
		if("head")
			return SLOT_HEAD
		if("mouth")
			return SLOT_MOUTH
		if("cloak")
			return SLOT_CLOAK
		if("armor")
			return SLOT_ARMOR
		if("suit")
			return SLOT_SHIRT
		if("belt")
			return SLOT_BELT
		if("legs")
			return SLOT_PANTS
		if("boots")
			return SLOT_SHOES
		if("wrists")
			return SLOT_WRISTS
		if("gloves")
			return SLOT_GLOVES
		if("ring")
			return SLOT_RING
		if("shoulder_l")
			return SLOT_BACK_L
		if("shoulder_r")
			return SLOT_BACK_R
		if("belt_l")
			return SLOT_BELT_L
		if("belt_r")
			return SLOT_BELT_R
	return null

/datum/tat_items/proc/get_slot_group_ui_slots(slot_group)
	switch(slot_group)
		if("neck", "mask", "head", "cloak", "armor", "wrists", "gloves", "ring")
			return list(slot_group)
		if("suit")
			return list("suit", "armor")
		if("shirt", "under")
			return list("suit")
		if("pants")
			return list("legs")
		if("shoes")
			return list("boots")
		if("belt")
			return list("belt", "belt_l", "belt_r")
		if("back")
			return list("shoulder_l", "shoulder_r")
		if("music")
			return list("shoulder_l", "shoulder_r", "belt", "belt_l", "belt_r", "hand_l", "hand_r")
	return list()

/datum/tat_items/proc/get_weapon_ui_slots(slot_group)
	switch(slot_group)
		if("greatsword", "polearm")
			return list("shoulder_l", "shoulder_r", "hand_l", "hand_r")
		if("sheath")
			return list("belt", "belt_l", "belt_r", "shoulder_l", "shoulder_r")
	return list("belt", "belt_l", "belt_r", "shoulder_l", "shoulder_r", "hand_l", "hand_r")

/datum/tat_items/proc/get_slot_flag_ui_slots(slot_flags)
	. = list()
	if(slot_flags & ITEM_SLOT_HEAD)
		. += "head"
	if(slot_flags & ITEM_SLOT_MASK)
		. += "mask"
	if(slot_flags & ITEM_SLOT_NECK)
		. += "neck"
	if(slot_flags & ITEM_SLOT_CLOAK)
		. += "cloak"
	if(slot_flags & (ITEM_SLOT_ARMOR | ITEM_SLOT_OCLOTHING))
		. += "armor"
	if(slot_flags & (ITEM_SLOT_SHIRT | ITEM_SLOT_ICLOTHING))
		. += "suit"
	if(slot_flags & (ITEM_SLOT_PANTS | ITEM_SLOT_ICLOTHING))
		. += "legs"
	if(slot_flags & ITEM_SLOT_WRISTS)
		. += "wrists"
	if(slot_flags & ITEM_SLOT_GLOVES)
		. += "gloves"
	if(slot_flags & ITEM_SLOT_SHOES)
		. += "boots"
	if(slot_flags & ITEM_SLOT_RING)
		. += "ring"
	if(slot_flags & ITEM_SLOT_BELT)
		. += "belt"

/datum/tat_items/proc/get_valid_loadout_ui_slots_for_item(obj/item/item_path)
	if(GLOB.tat_item_loadout_slots_cache[item_path])
		return GLOB.tat_item_loadout_slots_cache[item_path]

	var/list/entry = get_entry(item_path)
	var/slot_group = entry["slot_group"]
	var/list/result = get_slot_group_ui_slots(slot_group)
	result |= get_slot_flag_ui_slots(initial(item_path.slot_flags))
	if(ispath(item_path, /obj/item/rogue/instrument))
		result |= get_slot_group_ui_slots("music")
	else if(is_light_loadout_item(item_path, slot_group))
		result |= list("belt", "belt_l", "belt_r", "hand_l", "hand_r")
	else if(is_amulet_loadout_item(item_path, entry))
		result |= list("neck", "ring")
	else if(is_weapon_loadout_item(entry))
		result |= get_weapon_ui_slots(slot_group)
	GLOB.tat_item_loadout_slots_cache[item_path] = result
	return result

/datum/tat_items/proc/clear_loadout_slot(slot_id)
	for(var/item_path in item_loadout)
		var/list/loadout = item_loadout[item_path]
		var/list/slots = loadout["slots"]
		if(!(slot_id in slots))
			continue
		slots -= slot_id
		loadout["bag"]++
		normalize_loadout(item_path)
		return TRUE
	return FALSE

/datum/tat_items/proc/assign_item_to_loadout_slot(item_path, slot_id)
	if(get_amount(item_path) <= 0 || !(slot_id in get_valid_loadout_ui_slots_for_item(item_path)))
		return FALSE

	var/list/loadout = get_loadout(item_path)
	if(loadout["bag"] <= 0)
		return FALSE

	clear_loadout_slot(slot_id)
	loadout["slots"] += slot_id
	loadout["bag"]--
	normalize_loadout(item_path)
	return TRUE

/datum/tat_items/proc/move_item_to_stash(item_path, amount)
	if(get_amount(item_path) <= 0)
		return FALSE
	get_loadout(item_path)["bag"] -= amount
	normalize_loadout(item_path)
	return TRUE

/datum/tat_items/proc/move_item_to_bag(item_path, amount)
	if(get_amount(item_path) <= 0)
		return FALSE
	get_loadout(item_path)["bag"] += amount
	normalize_loadout(item_path)
	return TRUE

/datum/tat_items/proc/build_loadout_item_icon_payload(obj/item/item_path)
	var/list/paint = item_paint[item_path]
	if(!paint)
		return GLOB.tat_item_catalog_cache["[item_path]"]

	var/icon_file = initial(item_path.icon)
	var/base_state = initial(item_path.icon_state)
	var/icon/preview_icon = icon(icon_file, base_state, SOUTH, 1)
	if(paint["primary"])
		preview_icon.Blend(paint["primary"], ICON_MULTIPLY)
	if(paint["detail"] && initial(item_path.detail_tag))
		var/icon/detail_overlay = icon(icon_file, "[base_state][initial(item_path.detail_tag)]", SOUTH, 1)
		detail_overlay.Blend(paint["detail"], ICON_MULTIPLY)
		preview_icon.Blend(detail_overlay, ICON_OVERLAY)
	if(paint["altdetail"] && initial(item_path.altdetail_tag))
		var/icon/altdetail_overlay = icon(icon_file, "[base_state][initial(item_path.altdetail_tag)]", SOUTH, 1)
		altdetail_overlay.Blend(paint["altdetail"], ICON_MULTIPLY)
		preview_icon.Blend(altdetail_overlay, ICON_OVERLAY)
	return list(
		"icon" = icon2base64(preview_icon),
		"icon_state" = base_state,
	)

/datum/tat_items/proc/can_paint_item_path(item_path)
	var/static/list/paintable_types = list(
		/obj/item/clothing,
		/obj/item/storage,
		/obj/item/bedroll,
		/obj/item/flowercrown,
		/obj/item/legwears,
		/obj/item/undies,
		/obj/item/natural/cloth,
		/obj/item/caparison,
		/obj/item/reagent_containers/glass/bottle/clayvase,
		/obj/item/reagent_containers/glass/bottle/clayfancyvase,
		/obj/item/reagent_containers/glass/cup/claycup,
		/obj/item/reagent_containers/glass/bottle/claybottle,
		/obj/item/roguestatue/clay,
		/obj/item/roguestatue/glass,
	)
	for(var/paintable_type in paintable_types)
		if(ispath(item_path, paintable_type))
			return TRUE
	return FALSE

/datum/tat_items/proc/pick_tat_dye(mob/user, current_color, title)
	var/picked = tgui_color_picker(user, "Choose your dye:", title, current_color || "#FFFFFF", named_presets = COLOR_MAP)
	if(!picked)
		return null
	return sanitize_hexcolor(picked, 6, TRUE)

/datum/tat_items/proc/paint_loadout_item(obj/item/item_path, mob/user)
	if(get_amount(item_path) <= 0)
		return FALSE
	if(!can_paint_item_path(item_path))
		to_chat(user, span_warning("This loadout item cannot be dyed."))
		return FALSE

	var/list/options = list("Primary color" = "primary")
	if(initial(item_path.detail_color))
		options["Detail color"] = "detail"
	if(initial(item_path.altdetail_color))
		options["Alt detail color"] = "altdetail"

	var/choice = tgui_input_list(user, "Choose which loadout dye to edit.", "Loadout Dye", options + "Clear all")
	if(!choice)
		return FALSE
	if(choice == "Clear all")
		item_paint -= item_path
		return TRUE

	var/paint_key = options[choice]
	var/color = pick_tat_dye(user, item_paint[item_path]?[paint_key], choice)
	if(!color || get_amount(item_path) <= 0)
		return FALSE
	if(!item_paint[item_path])
		item_paint[item_path] = list()
	item_paint[item_path][paint_key] = color
	return TRUE

/datum/tat_items/proc/apply_loadout_metadata(item_path, obj/item/I)
	if(!get_granted_amount(item_path, TAT_ITEM_SOURCE_LOADOUT))
		return
	var/list/gear_list = owner_build.owner_preferences.gear_list
	for(var/item_name in gear_list)
		var/datum/loadout_item/item = GLOB.loadout_items_by_name[item_name]
		if(item?.path != item_path || item.triumph_cost)
			continue
		var/list/metadata = gear_list[item_name]
		if(!islist(metadata))
			return
		if(metadata["color"])
			I.add_atom_colour(metadata["color"], FIXED_COLOUR_PRIORITY)
		if(metadata["detail_color"] && I.detail_tag)
			I.detail_color = metadata["detail_color"]
		if(metadata["altdetail_color"] && I.altdetail_tag)
			I.altdetail_color = metadata["altdetail_color"]
		if(metadata["custom_name_parsed"])
			I.name = metadata["custom_name_parsed"]
		if(metadata["custom_desc_parsed"])
			I.desc = metadata["custom_desc_parsed"]
		I.update_icon()
		return

/datum/tat_items/proc/find_loadout_item(item_path)
	for(var/item_name in owner_build.owner_preferences?.gear_list)
		var/datum/loadout_item/item = GLOB.loadout_items_by_name[item_name]
		if(item?.path == item_path)
			return item

/datum/tat_items/proc/mark_loadout_copy(item_path, obj/item/I)
	if(!loadout_copies_left[item_path])
		return
	loadout_copies_left[item_path]--
	I.tat_loadout_item = find_loadout_item(item_path)
	if(I.tat_loadout_item && !I.tat_loadout_item.keep_loadout_stats)
		I.apply_loadout_reproduction()

/datum/tat_items/proc/apply_paint_to_item(item_path, obj/item/I)
	var/list/paint = item_paint[item_path]
	if(!paint)
		return
	if(paint["primary"])
		I.add_atom_colour(paint["primary"], FIXED_COLOUR_PRIORITY)
	if(paint["detail"] && I.detail_color)
		I.detail_color = paint["detail"]
	if(paint["altdetail"] && I.altdetail_color)
		I.altdetail_color = paint["altdetail"]
	I.update_icon()

/datum/tat_items/proc/spawn_build_item(mob/living/carbon/human/H, item_path)
	var/obj/item/I = new item_path(get_turf(H))
	if(QDELETED(I))
		return null
	if(!ispath(item_path, /obj/item/storage/belt/rogue/pouch/coins))
		I.AddComponent(/datum/component/unsellable, "was brought along as personal gear")
	apply_loadout_metadata(item_path, I)
	apply_paint_to_item(item_path, I)
	mark_loadout_copy(item_path, I)
	return I

/datum/tat_items/proc/add_item_path_to_mind_stash(mob/living/carbon/human/H, item_path, datum/loadout_item/loadout_item)
	ensure_runtime_item_entry(item_path)
	var/base_name = get_entry(item_path)["name"]
	var/key = base_name
	var/index = 2
	while(key in H.mind.special_items)
		key = "[base_name] ([index])"
		index++
	H.mind.special_items[key] = item_path
	H.mind.tat_stash_keys += key
	if(loadout_item)
		H.mind.loadout_stash[key] = loadout_item
	if(item_paint[item_path])
		H.mind.special_items_metadata[key] = list(
			"color" = item_paint[item_path]["primary"],
			"detail_color" = item_paint[item_path]["detail"],
			"altdetail_color" = item_paint[item_path]["altdetail"],
		)

/datum/tat_items/proc/put_into_storage_or_stash(obj/item/I, mob/living/carbon/human/H, item_path)
	for(var/slot_id in list(SLOT_BACK_L, SLOT_BACK_R, SLOT_BELT_L, SLOT_BELT_R, SLOT_BELT, SLOT_CLOAK))
		var/obj/item/storage_item = H.get_item_by_slot(slot_id)
		if(storage_item && SEND_SIGNAL(storage_item, COMSIG_TRY_STORAGE_INSERT, I, null, TRUE, TRUE))
			return
	if(ispath(item_path, /obj/item/storage/belt/rogue/pouch/coins))
		return
	var/datum/loadout_item/loadout_item = I.tat_loadout_item
	qdel(I)
	add_item_path_to_mind_stash(H, item_path, loadout_item)

/datum/tat_items/proc/spawn_item_to_exact_slot_or_bag(mob/living/carbon/human/H, item_path, equip_slot)
	var/obj/item/I = spawn_build_item(H, item_path)
	if(!I)
		return
	if(!H.get_item_by_slot(equip_slot) && H.equip_to_slot_if_possible(I, equip_slot, FALSE, TRUE, TRUE, TRUE))
		return
	if(!QDELETED(I))
		put_into_storage_or_stash(I, H, item_path)

/datum/tat_items/proc/spawn_item_to_loadout_hand(mob/living/carbon/human/H, item_path, slot_id)
	var/obj/item/I = spawn_build_item(H, item_path)
	if(!I)
		return
	var/placed
	if(slot_id == "hand_l")
		placed = H.put_in_l_hand(I)
	else
		placed = H.put_in_r_hand(I)
	if(placed || QDELETED(I))
		return
	for(var/ui_slot in get_valid_loadout_ui_slots_for_item(item_path))
		var/equip_slot = get_loadout_slot_equip_slot(ui_slot)
		if(!equip_slot || H.get_item_by_slot(equip_slot))
			continue
		if(H.equip_to_slot_if_possible(I, equip_slot, FALSE, TRUE, TRUE, TRUE))
			return
	put_into_storage_or_stash(I, H, item_path)

/datum/tat_items/proc/spawn_assigned_loadout_items(mob/living/carbon/human/H, list/assigned_slots)
	for(var/slot_id in get_loadout_ui_slot_ids())
		var/item_path = assigned_slots[slot_id]
		var/equip_slot = get_loadout_slot_equip_slot(slot_id)
		if(item_path && equip_slot)
			spawn_item_to_exact_slot_or_bag(H, item_path, equip_slot)

/datum/tat_items/proc/grant_default_roundstart_bag(mob/living/carbon/human/H, list/assigned_slots)
	for(var/item_path in get_all_item_paths())
		if(ispath(item_path, /obj/item/storage/backpack/rogue/backpack))
			return
	if(istype(H.get_item_by_slot(SLOT_BACK_L), /obj/item/storage/backpack/rogue) || istype(H.get_item_by_slot(SLOT_BACK_R), /obj/item/storage/backpack/rogue))
		return

	var/obj/item/satchel = spawn_build_item(H, /obj/item/storage/backpack/rogue/satchel)
	if(!assigned_slots["shoulder_l"] && H.equip_to_slot_if_possible(satchel, SLOT_BACK_L, FALSE, TRUE, TRUE, TRUE))
		return
	if(!assigned_slots["shoulder_r"])
		H.equip_to_slot_if_possible(satchel, SLOT_BACK_R, FALSE, TRUE, TRUE, TRUE)

/datum/tat_items/proc/spawn_loose_items(mob/living/carbon/human/H)
	for(var/item_path in get_all_item_paths())
		var/list/loadout = get_loadout(item_path)
		var/bag_amount = loadout["bag"]
		var/stash_amount = loadout["stash"]
		var/loadout_granted = get_granted_amount(item_path, TAT_ITEM_SOURCE_LOADOUT)
		if(loadout_granted)
			var/consumed = min(loadout_granted, length(loadout["slots"]) + bag_amount)
			LAZYSET(H.tat_consumed_loadout, item_path, consumed)
			stash_amount -= loadout_granted - consumed

		if(ispath(item_path, /obj/item/storage/belt/rogue/pouch/coins))
			bag_amount += stash_amount
			stash_amount = 0
		for(var/i in 1 to bag_amount)
			var/obj/item/I = spawn_build_item(H, item_path)
			if(I)
				put_into_storage_or_stash(I, H, item_path)
		for(var/i in 1 to stash_amount)
			add_item_path_to_mind_stash(H, item_path)

/datum/tat_items/proc/apply_to_human(mob/living/carbon/human/H)
	loadout_copies_left = build_loadout_granted_item_amounts()
	var/list/assigned_slots = list()
	for(var/item_path in item_loadout)
		for(var/slot_id in item_loadout[item_path]["slots"])
			assigned_slots[slot_id] = item_path

	spawn_assigned_loadout_items(H, assigned_slots)
	grant_default_roundstart_bag(H, assigned_slots)
	spawn_loose_items(H)
	for(var/slot_id in list("hand_l", "hand_r"))
		if(assigned_slots[slot_id])
			spawn_item_to_loadout_hand(H, assigned_slots[slot_id], slot_id)

/datum/tat_items/proc/export_to_list()
	var/list/exported_items = list()
	for(var/item_path in selected)
		exported_items["[item_path]"] = selected[item_path]

	var/list/exported_loadout = list()
	for(var/item_path in item_loadout)
		var/list/loadout = item_loadout[item_path]
		var/list/slots = loadout["slots"]
		exported_loadout["[item_path]"] = list("bag" = loadout["bag"], "slots" = slots.Copy())

	var/list/exported_paint = list()
	for(var/item_path in item_paint)
		var/list/paint = item_paint[item_path]
		exported_paint["[item_path]"] = paint.Copy()

	return list(
		"selected" = exported_items,
		"item_loadout" = exported_loadout,
		"item_paint" = exported_paint,
	)

/datum/tat_items/proc/import_from_list(list/data)
	if(!islist(data))
		return
	import_selected(data["selected"])
	import_loadout(data["item_loadout"])
	import_paint(data["item_paint"])

/datum/tat_items/proc/import_selected(list/data)
	if(!islist(data))
		return
	for(var/raw_path in data)
		var/item_path = text2path("[raw_path]")
		if(get_entry(item_path))
			selected[item_path] = tat_parse_number(data[raw_path], 0, 100)

/datum/tat_items/proc/import_loadout(list/data)
	if(!islist(data))
		return
	for(var/raw_path in data)
		var/item_path = text2path("[raw_path]")
		if(!item_path)
			continue
		var/list/loadout = data[raw_path]
		if(!islist(loadout))
			continue
		var/list/slots = list()
		if(islist(loadout["slots"]))
			slots = get_loadout_ui_slot_ids() & loadout["slots"]
		item_loadout[item_path] = list("bag" = tat_parse_number(loadout["bag"], 0, 100), "stash" = 0, "slots" = slots)

/datum/tat_items/proc/import_paint(list/data)
	if(!islist(data))
		return
	for(var/raw_path in data)
		var/item_path = text2path("[raw_path]")
		if(!item_path)
			continue
		var/list/imported_paint = data[raw_path]
		if(!islist(imported_paint))
			continue
		var/list/paint = list()
		for(var/paint_key in list("primary", "detail", "altdetail"))
			if(imported_paint[paint_key])
				paint[paint_key] = sanitize_hexcolor(imported_paint[paint_key], 6, TRUE)
		item_paint[item_path] = paint
