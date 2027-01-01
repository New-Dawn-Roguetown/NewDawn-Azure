/datum/erp_action/custom
	abstract_type = /datum/erp_action/custom
	name = "Custom action"
	category = ERP_CATEGORY_CUSTOM
	var/custom_id

	var/static/list/text_fields = list(
		"name" = ERP_MAX_ACTION_NAME,
		"description" = ERP_MAX_ACTION_MESSAGE,
		"message_start" = ERP_MAX_ACTION_MESSAGE,
		"message_tick" = ERP_MAX_ACTION_MESSAGE,
		"message_finish" = ERP_MAX_ACTION_MESSAGE,
		"message_climax_actor" = ERP_MAX_ACTION_MESSAGE,
		"message_climax_target" = ERP_MAX_ACTION_MESSAGE,
	)
	var/static/list/number_fields = list(
		"actor_arousal" = ERP_MAX_AROUSAL_GAIN,
		"target_arousal" = ERP_MAX_AROUSAL_GAIN,
		"actor_pain" = ERP_MAX_PAIN,
		"target_pain" = ERP_MAX_PAIN,
	)
	var/static/list/bool_fields = list(
		"check_same_tile",
		"require_grab",
		"needs_toy",
		"thrust",
	)
	var/static/list/choice_fields = list(
		"category" = list(
			ERP_CATEGORY_TOUCH,
			ERP_CATEGORY_ORAL,
			ERP_CATEGORY_INTERCOURSE,
			ERP_CATEGORY_TOYS,
			ERP_CATEGORY_TAIL,
			ERP_CATEGORY_EXTREME,
			ERP_CATEGORY_CUSTOM,
		),
		"scope" = list(ERP_SCOPE_PARTNER, ERP_SCOPE_SELF, ERP_SCOPE_BOTH),
		"sound" = list(ERP_SOUND_NONE, ERP_SOUND_SLAP, ERP_SOUND_WET, ERP_SOUND_MOUTH),
	)
	var/static/list/organ_fields = list("actor_organ", "target_organ")

/datum/erp_action/custom/get_id()
	return custom_id

/datum/erp_action/custom/get_data()
	. = ..()
	.["custom"] = TRUE
	.["fields"] = get_fields()

/datum/erp_action/custom/proc/get_fields()
	. = list("id" = custom_id)
	for(var/field in text_fields)
		.[field] = vars[field]
	for(var/field in number_fields)
		.[field] = vars[field]
	for(var/field in bool_fields)
		.[field] = vars[field]
	for(var/field in choice_fields)
		.[field] = vars[field]
	for(var/field in organ_fields)
		.[field] = vars[field]

/datum/erp_action/custom/proc/set_fields(list/fields)
	for(var/field in text_fields)
		if(istext(fields[field]))
			vars[field] = clean_text(fields[field], text_fields[field])
	for(var/field in number_fields)
		if(isnum(fields[field]))
			vars[field] = clamp(round(fields[field], 0.1), 0, number_fields[field])
	for(var/field in bool_fields)
		if(!isnull(fields[field]))
			vars[field] = !!fields[field]
	for(var/field in choice_fields)
		if(fields[field] in choice_fields[field])
			vars[field] = fields[field]
	for(var/field in organ_fields)
		if(istext(fields[field]) && GLOB.erp_organs[fields[field]])
			vars[field] = fields[field]
	if(!name)
		name = initial(name)
	masturbation = scope == ERP_SCOPE_SELF
	intensity = masturbation ? 1 : 2

/datum/erp_action/custom/proc/clean_text(text, max_length)
	var/static/regex/control_characters = regex(@"[\x00-\x1F\x7F]", "g")
	return trim(copytext_char(control_characters.Replace(text, " "), 1, max_length + 1))

/datum/erp_action/proc/get_template_fields()
	return list(
		"name" = name,
		"description" = description,
		"category" = category,
		"scope" = scope,
		"actor_organ" = actor_organ,
		"target_organ" = target_organ,
		"actor_arousal" = min(actor_arousal, ERP_MAX_AROUSAL_GAIN),
		"target_arousal" = min(target_arousal, ERP_MAX_AROUSAL_GAIN),
		"actor_pain" = min(actor_pain, ERP_MAX_PAIN),
		"target_pain" = min(target_pain, ERP_MAX_PAIN),
		"check_same_tile" = check_same_tile,
		"require_grab" = require_grab,
		"needs_toy" = needs_toy,
		"thrust" = thrust,
		"sound" = sound,
		"message_start" = message_start || "",
		"message_tick" = message_tick || "",
		"message_finish" = message_finish || "",
		"message_climax_actor" = message_climax_actor || "",
		"message_climax_target" = message_climax_target || "",
	)
