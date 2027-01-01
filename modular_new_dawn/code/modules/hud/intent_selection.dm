GLOBAL_LIST_INIT(new_dawn_grab_intent_icons, list(
	"inchoke",
	"ingrab",
))

GLOBAL_LIST_INIT(new_dawn_hindering_intent_icons, list(
	"inblock",
	"indaze",
	"inpunish",
	"inshove",
	"insilence",
	"intake",
))

GLOBAL_LIST_INIT(new_dawn_peaceful_intent_icons, list(
	"inchisel",
	"infeed",
	"infill",
	"inhoe",
	"inpeculate",
	"insplash",
	"intouch",
	"inuse",
))

/datum/intent/proc/get_hud_selection_state()
	if(istype(src, /datum/intent/grab))
		return "intentselected"

	if(icon_state in GLOB.new_dawn_grab_intent_icons)
		return "intentselected"

	if(icon_state in GLOB.new_dawn_hindering_intent_icons)
		return "intentselected_hinder"

	if(no_attack || (icon_state in GLOB.new_dawn_peaceful_intent_icons))
		return "intentselected_peaceful"

	return "intentselected_lethal"

/datum/intent/tie/get_hud_selection_state()
	return "intentselected_hinder"

/datum/intent/give/get_hud_selection_state()
	return "intentselected_peaceful"
