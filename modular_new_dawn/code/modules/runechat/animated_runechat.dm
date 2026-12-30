#define TYPING_LETTER_DELAY 0.4
#define TYPING_YELL_LETTER_DELAY 0.3
#define TYPING_MAX_STEPS 40
#define TYPING_READ_TIME (2.5 SECONDS)
#define TYPING_FADE_OFFSET -14
#define TYPING_CROWD_SIZE 5
#define TYPING_CROWD_RANGE 7
#define TYPING_MAX_ENTITY_LENGTH 10
#define TYPING_HIDDEN_STYLE "color: #00000000; -dm-text-outline: 0px #00000000;"

#define SPEECH_SHAKE_STEP_TIME 1
#define SPEECH_SHAKE_MIN_TIME (1 SECONDS)
#define SPEECH_SHAKE_MAX_TIME (3 SECONDS)

/datum/preferences
	var/animated_runechat = TRUE

/datum/chatmessage
	var/list/message_classes
	var/typing_wrapper
	var/created_at

/atom/movable
	var/speech_shake_ends_at = 0

/datum/chatmessage/proc/start_typing(complete_text, lifespan)
	var/wrapper_end = findtext(complete_text, ">")
	typing_wrapper = copytext(complete_text, 1, wrapper_end + 1)

	var/list/tokens = split_runechat_text(copytext(complete_text, wrapper_end + 1, -length("</span>")))
	var/list/letters = list()
	for(var/token in tokens)
		if(!is_runechat_tag(token))
			letters += token
	if(!length(letters))
		return lifespan

	if(is_spoken() && ismovable(message_loc) && HAS_TRAIT(message_loc, TRAIT_SHAKY_SPEECH))
		var/atom/movable/speaker = message_loc
		var/shake_time = clamp(length(letters) * TYPING_LETTER_DELAY, SPEECH_SHAKE_MIN_TIME, SPEECH_SHAKE_MAX_TIME)
		speaker.shake_from_speech(shake_time, is_yelled())

	if(!is_animated())
		return lifespan
	if(!can_type_out())
		return max(lifespan, TYPING_READ_TIME)

	var/typing_time = animate_typing(complete_text, tokens, letters)
	owned_by.time_speech_bubble(message_loc, created_at, typing_time)
	return max(lifespan, typing_time + TYPING_READ_TIME)

/datum/chatmessage/proc/is_animated()
	return owned_by?.prefs?.animated_runechat

/datum/chatmessage/proc/get_fade_offset()
	return is_animated() ? TYPING_FADE_OFFSET : 0

/datum/chatmessage/proc/is_spoken()
	return !("emote" in message_classes) && !("mindlink" in message_classes)

/datum/chatmessage/proc/is_yelled()
	return (SPAN_YELL in message_classes)

/datum/chatmessage/proc/can_type_out()
	if("virtual-speaker" in message_classes)
		return FALSE

	var/turf/speaker_turf = get_turf(message_loc)
	if(!speaker_turf)
		return FALSE

	var/listeners = 0
	for(var/client/listener as anything in GLOB.clients)
		var/mob/listener_mob = listener?.mob
		if(!isliving(listener_mob) || listener_mob == message_loc)
			continue

		var/turf/listener_turf = get_turf(listener_mob)
		if(listener_turf?.z != speaker_turf.z)
			continue
		if(get_dist(listener_turf, speaker_turf) > TYPING_CROWD_RANGE)
			continue

		listeners++
		if(listeners >= TYPING_CROWD_SIZE)
			return FALSE
	return TRUE

/datum/chatmessage/proc/animate_typing(complete_text, list/tokens, list/letters)
	var/yelled = is_yelled()
	var/letter_delay = yelled ? TYPING_YELL_LETTER_DELAY : TYPING_LETTER_DELAY
	var/letters_per_step = CEILING(length(letters) / TYPING_MAX_STEPS, 1)

	var/shown_text = ""
	var/closing_tags = ""
	var/shown_letters = 0
	var/step_time = 0
	var/typing_time = 0

	message.maptext = typed_maptext("", get_word_remainder(letters, 1))
	message.alpha = 150
	animate(message, time = 0)

	for(var/token in tokens)
		shown_text += token
		if(is_runechat_tag(token))
			closing_tags = update_closing_tags(closing_tags, token)
			continue

		shown_letters++
		step_time += letter_delay
		var/finished = (shown_letters == length(letters))
		if(!finished)
			step_time += get_typing_pause(token, letters[shown_letters + 1])
			if(shown_letters % letters_per_step)
				continue

		var/step_text = "[shown_text][closing_tags]"
		typing_time += step_time

		if(finished)
			animate(maptext = complete_text, pixel_w = 0, pixel_z = 0, time = step_time)
		else
			var/step_maptext = typed_maptext(step_text, get_word_remainder(letters, shown_letters + 1))
			if(yelled)
				animate(maptext = step_maptext, pixel_w = rand(-3, 3), pixel_z = rand(-1, 3), time = step_time)
			else
				animate(maptext = step_maptext, time = step_time)
		step_time = 0

	return typing_time

/datum/chatmessage/proc/typed_maptext(shown_text, hidden_text)
	return "[typing_wrapper][shown_text]<span style='[TYPING_HIDDEN_STYLE]'>[hidden_text]</span></span>"

/atom/movable/proc/shake_from_speech(duration, yelled)
	if(world.time < speech_shake_ends_at)
		return
	speech_shake_ends_at = world.time + duration

	var/strength = yelled ? 3 : 1
	var/shakes = round(duration / (SPEECH_SHAKE_STEP_TIME * 2))
	for(var/shake in 1 to shakes)
		var/offset_x = pick(-1, 1) * strength
		var/offset_y = rand(1, 1 + strength)
		var/angle = pick(-1, 1) * rand(2, 3 * strength)

		if(shake == 1)
			animate(src, pixel_w = offset_x, pixel_z = offset_y, transform = matrix().Turn(angle), time = SPEECH_SHAKE_STEP_TIME, flags = ANIMATION_RELATIVE|ANIMATION_PARALLEL)
		else
			animate(pixel_w = offset_x, pixel_z = offset_y, transform = matrix().Turn(angle), time = SPEECH_SHAKE_STEP_TIME, flags = ANIMATION_RELATIVE)
		animate(pixel_w = -offset_x, pixel_z = -offset_y, transform = matrix().Turn(-angle), time = SPEECH_SHAKE_STEP_TIME, flags = ANIMATION_RELATIVE)

/proc/is_runechat_tag(token)
	return length(token) > 1 && token[1] == "<"

/proc/split_runechat_text(text)
	. = list()
	var/position = 1
	var/text_length = length(text)

	while(position <= text_length)
		var/letter = text[position]
		var/token_end = 0
		if(letter == "<")
			token_end = findtext(text, ">", position)
		else if(letter == "&")
			token_end = findtext(text, ";", position, min(position + TYPING_MAX_ENTITY_LENGTH, text_length + 1))

		if(token_end)
			letter = copytext(text, position, token_end + 1)
		. += letter
		position += length(letter)

/proc/get_word_remainder(list/letters, position)
	var/word_end = letters.Find(" ", position) || length(letters) + 1
	return letters.Join("", position, word_end)

/proc/update_closing_tags(closing_tags, tag)
	if(tag[2] == "/")
		return copytext(closing_tags, findtext(closing_tags, ">") + 1)

	var/static/regex/tag_name = new(@"^<([A-Za-z]+)")
	if(!tag_name.Find(tag))
		return closing_tags

	var/name = lowertext(tag_name.group[1])
	if(name == "br" || name == "img" || name == "hr")
		return closing_tags
	return "</[name]>[closing_tags]"

/proc/get_typing_pause(letter, next_letter)
	var/static/list/pauses = list(
		"," = 0.25 SECONDS,
		"." = 0.4 SECONDS,
		"-" = 0.2 SECONDS,
		"!" = 0.2 SECONDS,
		"?" = 0.15 SECONDS,
	)
	if(pauses[next_letter])
		return 0
	return pauses[letter] || 0

#undef TYPING_LETTER_DELAY
#undef TYPING_YELL_LETTER_DELAY
#undef TYPING_MAX_STEPS
#undef TYPING_READ_TIME
#undef TYPING_FADE_OFFSET
#undef TYPING_CROWD_SIZE
#undef TYPING_CROWD_RANGE
#undef TYPING_MAX_ENTITY_LENGTH
#undef TYPING_HIDDEN_STYLE
#undef SPEECH_SHAKE_STEP_TIME
#undef SPEECH_SHAKE_MIN_TIME
#undef SPEECH_SHAKE_MAX_TIME
