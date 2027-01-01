/datum/preferences
	var/list/emote_favourites = list()

/client/proc/set_emote_favourite(emote_name, is_favourite)
	if(!prefs || !istext(emote_name))
		return

	if(!is_favourite)
		prefs.emote_favourites -= emote_name
	else if(has_emote_verb(emote_name))
		prefs.emote_favourites |= emote_name

	addtimer(CALLBACK(prefs, TYPE_PROC_REF(/datum/preferences, save_preferences)), 3 SECONDS, TIMER_UNIQUE | TIMER_OVERRIDE)
	send_emote_favourites()

/client/proc/has_emote_verb(emote_name)
	var/list/available_verbs = verbs.Copy()
	if(mob)
		available_verbs += mob.verbs

	for(var/procpath/available_verb as anything in available_verbs)
		if(available_verb.hidden || available_verb.name != emote_name)
			continue
		if(findtext(available_verb.category, "Emotes") == 1)
			return TRUE

	return FALSE

/client/proc/send_emote_favourites()
	if(prefs)
		stat_panel.send_message("update_emote_favourites", prefs.emote_favourites)
