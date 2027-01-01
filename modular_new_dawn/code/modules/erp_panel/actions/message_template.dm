/datum/erp_action/proc/render_message(template, datum/erp_link/link)
	if(!template)
		return null
	. = html_encode(template)
	. = resolve_message_condition(., "rough", link.force >= SEX_FORCE_HIGH)
	. = resolve_message_condition(., "knot", link.is_knotting())
	. = resolve_message_condition(., "big", link.has_large_breasts(link.target))
	. = replacetext(., "{force}", link.get_force_adverb())
	. = replacetext(., "{speed}", link.get_speed_adverb())
	. = replacetext(., "{actor_their}", link.actor.p_their())
	. = replacetext(., "{actor_them}", link.actor.p_them())
	. = replacetext(., "{target_their}", link.target.p_their())
	. = replacetext(., "{target_them}", link.target.p_them())
	. = replacetext(., "{actor}", "[link.actor]")
	. = replacetext(., "{target}", "[link.target]")

/datum/erp_action/proc/resolve_message_condition(text, condition, result)
	var/opening = "{[condition]?"
	var/start = findtext(text, opening)
	while(start)
		var/finish = findtext(text, "}", start)
		if(!finish)
			return text
		var/body_start = start + length(opening)
		var/separator = findtext(text, ":", body_start, finish)
		var/replacement = ""
		if(!separator)
			separator = finish
		if(result)
			replacement = copytext(text, body_start, separator)
		else if(separator < finish)
			replacement = copytext(text, separator + 1, finish)
		text = copytext(text, 1, start) + replacement + copytext(text, finish + 1)
		start = findtext(text, opening, start + length(replacement))
	return text
