GLOBAL_DATUM(chat_box_target, /mob)
GLOBAL_LIST_EMPTY(chat_box_lines)

/proc/to_chat_boxed(mob/target, message)
	if(target && target == GLOB.chat_box_target)
		to_chat(target, message)
		return

	if(!target?.client?.prefs?.no_examine_blocks)
		message = examine_block(message)

	to_chat(target, message)

/proc/start_chat_box(mob/target)
	GLOB.chat_box_target = target
	GLOB.chat_box_lines = list()

/proc/finish_chat_box()
	var/mob/target = GLOB.chat_box_target
	var/list/lines = GLOB.chat_box_lines
	GLOB.chat_box_target = null
	GLOB.chat_box_lines = list()

	if(length(lines))
		to_chat_boxed(target, span_info(lines.Join("\n")))
