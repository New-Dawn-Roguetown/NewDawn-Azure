/datum/preferences
	var/defiant = TRUE
	var/datum/erp_profile/erp_profile

/datum/preferences/proc/get_erp_profile()
	if(!erp_profile)
		erp_profile = new(src)
	return erp_profile

/datum/preferences/proc/load_erp_profile(savefile/S)
	var/saved_profile
	S["erp_profile"] >> saved_profile
	erp_profile = new(src)
	erp_profile.deserialize(saved_profile)

/datum/preferences/proc/save_erp_profile(savefile/S)
	if(!erp_profile)
		return
	WRITE_FILE(S["erp_profile"], erp_profile.serialize())

/datum/preferences/proc/load_defiant(savefile/S)
	S["defiant"] >> defiant
	defiant = sanitize_bool(defiant, TRUE)

/datum/preferences/proc/toggle_defiant(mob/user)
	defiant = !defiant
	var/mob/living/carbon/human/character = user
	if(istype(character) && character.real_name == real_name)
		character.defiant = defiant

/datum/erp_profile
	var/datum/preferences/prefs
	var/moaning = TRUE
	var/list/sensitivity = list()
	var/list/kinks = list()
	var/list/favourites = list()
	var/list/datum/erp_action/custom/custom_actions = list()
	var/next_custom_id = 1

/datum/erp_profile/New(datum/preferences/new_prefs)
	. = ..()
	prefs = new_prefs

/datum/erp_profile/proc/serialize()
	var/list/saved_actions = list()
	for(var/action_id in custom_actions)
		var/datum/erp_action/custom/action = custom_actions[action_id]
		saved_actions += list(action.get_fields())
	return json_encode(list(
		"version" = ERP_PROFILE_VERSION,
		"moaning" = moaning,
		"sensitivity" = sensitivity,
		"kinks" = kinks,
		"favourites" = favourites,
		"custom_actions" = saved_actions,
		"next_custom_id" = next_custom_id,
	))

/datum/erp_profile/proc/deserialize(saved_profile)
	var/list/saved = istext(saved_profile) ? safe_json_decode(saved_profile) : null
	if(!islist(saved))
		return
	moaning = sanitize_bool(saved["moaning"], TRUE)
	next_custom_id = sanitize_integer(saved["next_custom_id"], 1, INFINITY, 1)

	var/list/saved_sensitivity = saved["sensitivity"]
	if(islist(saved_sensitivity))
		for(var/organ_id in saved_sensitivity)
			set_sensitivity(organ_id, saved_sensitivity[organ_id])

	var/list/saved_kinks = saved["kinks"]
	if(islist(saved_kinks))
		for(var/kink_id in saved_kinks)
			set_kink(kink_id, saved_kinks[kink_id])

	var/list/saved_actions = saved["custom_actions"]
	if(islist(saved_actions))
		for(var/list/fields in saved_actions)
			load_custom_action(fields)

	var/list/saved_favourites = saved["favourites"]
	if(islist(saved_favourites))
		for(var/action_id in saved_favourites)
			if(get_action(action_id) && length(favourites) < ERP_MAX_FAVOURITES)
				favourites |= action_id

/datum/erp_profile/proc/save()
	addtimer(CALLBACK(prefs, TYPE_PROC_REF(/datum/preferences, save_preferences)), 3 SECONDS, TIMER_UNIQUE | TIMER_OVERRIDE)

/datum/erp_profile/proc/get_action(action_id)
	if(!istext(action_id))
		return null
	return GLOB.erp_actions[action_id] || custom_actions[action_id]

/datum/erp_profile/proc/load_custom_action(list/fields)
	if(length(custom_actions) >= ERP_MAX_CUSTOM_ACTIONS)
		return
	var/custom_id = fields["id"]
	if(!istext(custom_id) || !findtext(custom_id, regex(@"^custom_\d+$")) || custom_actions[custom_id])
		return
	var/datum/erp_action/custom/action = new()
	action.custom_id = custom_id
	action.set_fields(fields)
	custom_actions[custom_id] = action
	next_custom_id = max(next_custom_id, text2num(copytext(custom_id, length("custom_") + 1)) + 1)

/datum/erp_profile/proc/create_custom_action(list/fields)
	if(!islist(fields) || length(custom_actions) >= ERP_MAX_CUSTOM_ACTIONS)
		return null
	var/datum/erp_action/custom/action = new()
	action.custom_id = "custom_[next_custom_id++]"
	action.set_fields(fields)
	custom_actions[action.custom_id] = action
	save()
	return action

/datum/erp_profile/proc/delete_custom_action(action_id)
	if(!istext(action_id) || !custom_actions[action_id])
		return FALSE
	custom_actions -= action_id
	favourites -= action_id
	save()
	return TRUE

/datum/erp_profile/proc/toggle_favourite(action_id)
	if(!get_action(action_id))
		return FALSE
	if(action_id in favourites)
		favourites -= action_id
	else if(length(favourites) < ERP_MAX_FAVOURITES)
		favourites += action_id
	else
		return FALSE
	save()
	return TRUE

/datum/erp_profile/proc/get_sensitivity(organ_id)
	var/value = sensitivity[organ_id]
	return isnull(value) ? 1 : value

/datum/erp_profile/proc/set_sensitivity(organ_id, value)
	var/datum/erp_organ/organ = istext(organ_id) ? GLOB.erp_organs[organ_id] : null
	if(!organ?.has_sensitivity || !isnum(value))
		return FALSE
	sensitivity[organ_id] = clamp(round(value, 0.1), 0, ERP_MAX_SENSITIVITY)
	return TRUE

/datum/erp_profile/proc/set_kink(kink_id, value)
	if(!istext(kink_id) || !GLOB.erp_kinks[kink_id] || !isnum(value))
		return FALSE
	kinks[kink_id] = clamp(round(value), ERP_KINK_DISLIKE, ERP_KINK_LIKE)
	return TRUE

/datum/erp_profile/proc/get_kink_multiplier(mob/living/carbon/human/owner, mob/living/carbon/human/partner, datum/erp_link/link)
	var/total = 0
	for(var/kink_id in kinks)
		if(kinks[kink_id] == ERP_KINK_NEUTRAL)
			continue
		var/datum/erp_kink/kink = GLOB.erp_kinks[kink_id]
		if(kink.is_active(owner, partner, link))
			total += kinks[kink_id]
	return max(1 + clamp(total, -2, 2) * 0.5, 0.25)
