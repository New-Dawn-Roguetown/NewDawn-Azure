/obj/item/reagent_containers/food/snacks/get_item_details(mob/user)
	. = ..()
	. += food_examine_lines(user)

/proc/format_item_detail(text, value_class)
	var/static/regex/unwanted_text = new(@"\s*\([^)]*\)|</?b>|\.$", "g")

	var/separator = findtext(text, ": ")
	var/value_start = separator + 2
	if(!separator)
		separator = findtext(text, " ")
		value_start = separator + 1

	var/label = uppertext(copytext(text, 1, separator))
	var/value = capitalize(unwanted_text.Replace(copytext(text, value_start), ""))
	if(value_class)
		value = "<span class='[value_class]'>[value]</span>"
	return "<b>[label]:</b> [value]"
