/datum/preferences/proc/apply_fixed_preferences()
	shake = TRUE
	grain = TRUE
	full_examine = TRUE
	no_redflash = FALSE
	no_language_fonts = FALSE
	showrolls = FALSE
	combat_toggles &= ~XP_TEXT
	combat_toggles |= CMODE_ERP_BLOCK
