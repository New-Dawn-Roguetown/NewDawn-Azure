#define FLAT_EXAMINE_ICON_CACHE_SIZE 500

/atom/proc/get_examine_icon(mob/user)
	if(icon)
		return icon2base64html(src)

/obj/get_examine_icon(mob/user)
	if(!icon || (!length(overlays) && !length(underlays) && !color))
		return ..()
	return get_flat_examine_icon(src)

/obj/item/mattcoin/get_examine_icon(mob/user)
	if(name != fakename)
		return ..()

	if(fakename == /obj/item/clothing/ring/gold::name)
		return get_type_examine_icon(/obj/item/clothing/ring/gold)
	return get_type_examine_icon(/obj/item/clothing/ring/ruby)

/obj/item/speakerinq/get_examine_icon(mob/user)
	if(active_equipped)
		return get_type_examine_icon(/obj/item/clothing/ring/signet/psy)
	return ..()

/proc/get_flat_examine_icon(atom/target)
	var/static/list/icons_by_appearance = list()

	var/target_appearance = target.appearance
	if(!icons_by_appearance[target_appearance])
		if(length(icons_by_appearance) >= FLAT_EXAMINE_ICON_CACHE_SIZE)
			icons_by_appearance.Cut()

		var/icon/flat_icon = getFlatIcon(target, SOUTH, no_anim = TRUE)
		icons_by_appearance[target_appearance] = "<img class='icon' src='data:image/png;base64,[icon2base64(flat_icon)]'>"
	return icons_by_appearance[target_appearance]

/proc/get_type_examine_icon(atom/atom_type)
	var/static/list/icons_by_type = list()

	if(!icons_by_type[atom_type])
		var/icon/type_icon = icon(initial(atom_type.icon), initial(atom_type.icon_state), SOUTH, 1)
		icons_by_type[atom_type] = "<img class='icon' src='data:image/png;base64,[icon2base64(type_icon)]'>"
	return icons_by_type[atom_type]

#undef FLAT_EXAMINE_ICON_CACHE_SIZE
