/proc/highlight_examine_name(examine_name)
	var/static/regex/item_name = regex(@"^(<img[^>]*>\s*)?((?:an?|the|some)\s+)?(<span[^>]*>[^<]*</span>\s*)?([^(<]+)")
	if(!item_name.Find(examine_name))
		return examine_name

	var/lead = "[item_name.group[1]][item_name.group[2]][item_name.group[3]]"
	var/title = trim_right(item_name.group[4])
	var/rest = copytext(examine_name, length(lead) + length(title) + 1)
	return "[lead]<em>[title]</em>[rest]"
