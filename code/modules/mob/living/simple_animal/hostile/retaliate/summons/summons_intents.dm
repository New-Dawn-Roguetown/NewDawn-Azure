/datum/intent/simple/elemental_unarmed
	name = "elemental unarmed"
	icon_state = "instrike"
	attack_verb = list("punches", "strikes", "rolls on", "crushes")
	animname = "strike"
	blade_class = BCLASS_BLUNT
	hitsound = null
	chargetime = 0
	// [NEW-DAWN-EDIT] - VRCOMBAT
	// penfactor = PEN_NONE // NEW-DAWN-EDIT - ORIGINAL
	penfactor = 0
	// [/NEW-DAWN-EDIT]
	swingdelay = 3

/datum/intent/simple/elementalt2_unarmed
	name = "elemental unarmed"
	icon_state = "instrike"
	attack_verb = list("punches", "strikes", "kicks", "steps on", "crushes")
	animname = "strike"
	blade_class = BCLASS_SMASH
	hitsound = null
	chargetime = 0
	// [NEW-DAWN-EDIT] - VRCOMBAT
	// penfactor = PEN_NONE // NEW-DAWN-EDIT - ORIGINAL
	penfactor = 0
	// [/NEW-DAWN-EDIT]
	swingdelay = 3
