#define REPORT_SECTION_DIVIDER "<hr>"

/mob/living/proc/get_traits_report()
	var/list/sections = list()
	var/list/trait_lines = list()

	for(var/trait in GLOB.roguetraits)
		if(!HAS_TRAIT(src, trait))
			continue

		if(trait == TRAIT_BADTRAINER && HAS_TRAIT_FROM(src, trait, PROTEGE_TRAIT))
			trait_lines += "Protégé - [span_info("A veteran has taken me under their wing and can teach me up to one skill level below their own. I am too green to pass it on, though.")]"
			continue

		trait_lines += "[trait] - [span_info(GLOB.roguetraits[trait])]"

	if(!length(trait_lines))
		trait_lines += span_warning("I have no special traits.")

	sections += trait_lines.Join("\n")
	return sections.Join(REPORT_SECTION_DIVIDER)

/mob/living/carbon/human/get_traits_report()
	var/list/sections = list()

	var/list/flaw_lines = list()
	for(var/datum/charflaw/flaw as anything in charflaws)
		flaw_lines += span_info(flaw.desc)

	if(length(flaw_lines))
		sections += flaw_lines.Join("\n")

	if(mind?.language_holder)
		var/list/language_lines = list()
		for(var/language_type in mind.language_holder.languages)
			if(!ispath(language_type, /datum/language))
				continue

			var/datum/language/language = language_type
			language_lines += span_info("[initial(language.name)] - ,[initial(language.key)]")

		if(!length(language_lines))
			language_lines += span_warning("I don't know any languages.")

		sections += language_lines.Join("\n")

	sections += ..()
	return sections.Join(REPORT_SECTION_DIVIDER)

/mob/living/carbon/human/proc/get_mood_report()
	var/list/sections = list()

	var/list/flaw_lines = list()
	for(var/datum/charflaw/flaw as anything in charflaws)
		flaw_lines += span_info(flaw.desc)

	if(length(flaw_lines))
		sections += flaw_lines.Join("\n")

	var/list/stressor_lines = get_stressor_lines(get_positive_stressors())
	stressor_lines += get_stressor_lines(get_negative_stressors())
	if(!length(stressor_lines))
		stressor_lines += span_info("Nothing in particular is on my mind.")

	sections += stressor_lines.Join("\n")
	return sections.Join(REPORT_SECTION_DIVIDER)

/mob/living/carbon/human/proc/get_stressor_lines(list/stressors)
	var/list/amounts = list()
	for(var/datum/stressevent/stressor in stressors)
		amounts[stressor.type]++

	var/list/lines = list()
	for(var/datum/stressevent/stressor in stressors)
		var/amount = amounts[stressor.type]
		if(!amount)
			continue

		amounts -= stressor.type

		var/description = stressor.desc
		if(islist(stressor.desc))
			description = pick(stressor.desc)

		if(amount > 1)
			description = "[description] (x[amount])"

		lines += "[description]"

	return lines

#undef REPORT_SECTION_DIVIDER
