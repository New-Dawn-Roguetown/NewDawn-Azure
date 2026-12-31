/datum/skill/proc/get_details()
	var/list/details = list()
	if(desc)
		details += desc
	#ifdef USES_TRAIT_SKILL_GATING
	if(max_untraited_level < SKILL_LEVEL_LEGENDARY)
		details += "<hr>This skill is capped at [skill_to_string(max_untraited_level)] without the proper traits. The following traits increase the maximum level you can reach:"
	for(var/trait_name in trait_uncap)
		details += "[span_greentext(trait_name)]: [skill_to_string(trait_uncap[trait_name])]."
	#else
	details += span_warning("Note: Trait based skill gating is disabled on this server. The traits exist, but the skill cap will not apply.")
	#endif
	return details.Join("<br>")

/datum/skill/proc/get_name_with_details()
	var/details = get_details()
	if(!details)
		return name
	return SPAN_TOOLTIP_DANGEROUS_HTML(details, name)
