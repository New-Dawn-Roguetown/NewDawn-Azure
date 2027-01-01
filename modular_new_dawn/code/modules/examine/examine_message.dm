/proc/examine_message(mob/viewer, list/lines)
	var/message = "<div class='examine_text'>[lines.Join("\n")]</div>"
	if(viewer?.client?.prefs?.no_examine_blocks)
		return message

	return examine_block(message)

/proc/capitalize_lines(list/lines)
	var/static/regex/first_letter = regex(@"^((?:<[^>]*>|\s)*)([a-z])")
	. = list()

	for(var/line in lines)
		if(first_letter.Find(line))
			var/lead = first_letter.group[1]
			var/letter = first_letter.group[2]
			line = lead + uppertext(letter) + copytext(line, length(lead) + 2)

		. += line
