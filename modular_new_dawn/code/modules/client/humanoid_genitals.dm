/datum/species
	var/humanoid_genitals = FALSE

/datum/species/human
	humanoid_genitals = TRUE

/datum/species/elf
	humanoid_genitals = TRUE

/datum/species/dwarf
	humanoid_genitals = TRUE

/datum/species/aasimar
	humanoid_genitals = TRUE

/datum/species/tieberian
	humanoid_genitals = TRUE

/datum/species/goblinp
	humanoid_genitals = TRUE

/datum/species/orc
	humanoid_genitals = TRUE

/datum/species/halforc
	humanoid_genitals = TRUE

/datum/species/construct/metal
	humanoid_genitals = TRUE

/datum/species/New()
	. = ..()
	if(!humanoid_genitals)
		return

	var/penis_index = customizers?.Find(/datum/customizer/organ/penis/anthro)
	if(penis_index)
		customizers[penis_index] = /datum/customizer/organ/penis/humanoid

/datum/customizer/organ/penis/humanoid
	customizer_choices = list(/datum/customizer_choice/organ/penis/human_anthro)

/datum/customizer_choice/organ/penis/human_anthro/validate_entry(datum/preferences/prefs, datum/customizer_entry/entry)
	..()
	if(entry.customizer_type != /datum/customizer/organ/penis/humanoid)
		return

	var/datum/customizer_entry/organ/penis/penis_entry = entry
	penis_entry.sheath_type = SHEATH_TYPE_NONE

/datum/customizer_choice/organ/penis/human_anthro/tgui_pref_choices(datum/preferences/prefs, datum/customizer_entry/entry, customizer_type)
	. = ..()
	if(entry.customizer_type == /datum/customizer/organ/penis/humanoid)
		.["sheath_type"] = null

/datum/customizer_choice/organ/penis/human_anthro/handle_tgui_act(list/params, datum/tgui/ui, datum/preferences/prefs, datum/customizer_entry/entry, customizer_type)
	var/is_humanoid = entry.customizer_type == /datum/customizer/organ/penis/humanoid
	if(is_humanoid && params["customizer_task"] == "sheath_type")
		return TRUE
	return ..()

/datum/preferences/validate_customizer_entries()
	var/penis_type = /datum/customizer/organ/penis/anthro
	if(pref_species.humanoid_genitals)
		penis_type = /datum/customizer/organ/penis/humanoid

	if(penis_type in pref_species.customizers)
		for(var/datum/customizer_entry/organ/penis/entry in customizer_entries)
			entry.customizer_type = penis_type
			if(pref_species.humanoid_genitals)
				entry.customizer_choice_type = /datum/customizer_choice/organ/penis/human_anthro
	return ..()
