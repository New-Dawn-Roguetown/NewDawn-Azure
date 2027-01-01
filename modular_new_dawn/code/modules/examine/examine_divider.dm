/proc/insert_examine_divider(list/lines, line_index)
	if(!line_index || line_index >= length(lines))
		return

	lines[line_index] = "[lines[line_index]]<hr>[lines[line_index + 1]]"
	lines.Cut(line_index + 1, line_index + 2)
