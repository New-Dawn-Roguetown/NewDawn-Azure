/proc/wound_tooltip(tip, text)
	if(!tip || !text)
		return text
	return SPAN_TOOLTIP(tip, text)

/datum/wound
	var/check_tip

/obj/item/bodypart/proc/necrosis_tip()
	if(owner && (owner.mob_biotypes & MOB_UNDEAD))
		return STATUS_TIP_NECROSIS_UNDEAD
	return (body_zone in GLOB.vital_body_zones) ? STATUS_TIP_NECROSIS_VITAL : STATUS_TIP_NECROSIS

/obj/item/bodypart/proc/skeleton_tip()
	if(owner && (owner.mob_biotypes & MOB_UNDEAD))
		return STATUS_TIP_SKELETON_UNDEAD
	return STATUS_TIP_SKELETON

/datum/wound/infection/get_check_name(mob/user)
	if(!check_name)
		return null
	var/vital = (bodypart_owner?.body_zone in GLOB.vital_body_zones)
	var/festering = infection_stage == INFECTION_STAGE_FESTERING
	var/tip = "The wound is hot, red and swollen. I should wash it out with strong alcohol or sear it with fire before it festers."
	if(festering && vital)
		tip = "The sickly yellow-green flesh oozes and weeps. I must purify it with fire and spirits before it turns to gangrene!"
	else if(festering)
		tip = "The sickly yellow-green flesh oozes and weeps. I should clean it with alcohol or burn away the rot."
	else if(vital)
		tip = "The wound over my vitals is hot, red and swollen. If it rots here it will kill me. I should wash it out with strong alcohol or sear it with fire before it festers."
	return wound_tooltip(tip, check_name)

/datum/wound/artery
	check_tip = "A great vessel is cut and pumping my blood away! I need to sew or sear it shut, if I live that long."

/datum/wound/artery/neck
	check_tip = "The great vessel in my neck is cut and gushes blood! I need to sew or sear it shut, if I live that long."

/datum/wound/artery/chest
	check_tip = "The great vessel of my heart is torn open and leaking! I need to sew or sear it shut, if I live that long."

/datum/wound/artery/reattachment
	check_tip = "The limb has not been sewn to my body! Blood gushes from the edges! It will not move until it is stitched."

/datum/wound/integrity
	check_tip = "An etheric conduit is severed and sparking. It must be sewn shut, and something jammed into it will stop the shocks."

/datum/wound/integrity/neck
	check_tip = "The vocal sigil is cracked and sparking. It must be sewn shut before it fails entirely."

/datum/wound/integrity/chest
	check_tip = "The core lattice is breached and sparking. It must be sewn shut before it fails entirely."

/datum/wound/burn/frostbite
	check_tip = "The flesh is frozen and dying! A warming poultice or burn salve will help. Left untreated, I fear it may fall away."

/datum/wound/burn/electrical
	check_tip = "Lightning has scorched a path through my flesh! Burn salve, stitches and rest will mend it."

/datum/wound/burn/acid
	check_tip = "Acid eats at my flesh! Neutralizing powder or magic can stop it."

/datum/wound/burn/charred
	check_tip = "The flesh is burnt black and cracked! A burn salve and stitches will help it heal."

/datum/wound/dislocation
	check_tip = "The joint is out of its socket. Someone must force the bone back into place."

/datum/wound/dislocation/neck
	check_tip = "My neck is out of joint. Someone must carefully force it back into place."

/datum/wound/dismemberment
	check_tip = "A ragged stump where my limb once was! It must be sewn or seared shut."

/datum/wound/fracture
	check_tip = "My bone is broken and will not knit on its own. I need surgery to set the bone."

/datum/wound/fracture/head
	check_tip = "My skull is cracked! A surgeon must open the scalp and set the bone, if I live that long."

/datum/wound/fracture/head/shatter
	check_tip = "My skull is shattered! My body will not answer me! I need surgery to set the bone."

/datum/wound/fracture/head/brain/shatter
	check_tip = "My skull is shattered and my body will not answer me. I need surgery to set the bone."

/datum/wound/fracture/mouth
	check_tip = "My jaw is broken and I cannot bite or speak clearly. A surgeon must set the bone."

/datum/wound/fracture/neck
	check_tip = "A bone in my neck is broken! I need surgery to set the bone."

/datum/wound/fracture/neck/shatter
	check_tip = "My neck is shattered and I cannot move! I need surgery to set the bone, if I live that long."

/datum/wound/fracture/chest
	check_tip = "My ribs are broken! The splinters threaten my organs! I need surgery to set the bones."

/datum/wound/fracture/groin
	check_tip = "My pelvis is broken! My legs will not carry me! I need surgery to set the bone."

/datum/wound/puncture/drilling
	check_tip = "A surgical hole bored into the bone. It must be sewn or seared shut when the work is done."

/datum/wound/slash/incision
	check_tip = "A surgical cut held open for medical work. It must be sewn or seared shut when the work is done."

/datum/wound/slash/incision/construct
	check_tip = "An access hatch, left open for work. It must be sewn shut when the work is done."

/datum/wound/slash/disembowel
	check_tip = "My belly is torn open, my guts are spilling out! I need it sewn shut and to have new organs put in by a surgeon."

/datum/wound/slash/vein
	check_tip = "A vein has been opened to let blood and bad humours. It must be sewn or seared shut."

/datum/wound/facial/ears
	check_tip = "My ears are ruined and I can barely hear! Rest, medicine or new ears will fix it."

/datum/wound/facial/eyes
	check_tip = "My eyes are wounded and my sight is failing! Rest, medicine or new eyes will fix it."

/datum/wound/facial/tongue
	check_tip = "My tongue has been torn out! A surgeon could put in a new one to let me speak again."

/datum/wound/facial/disfigurement
	check_tip = "My face is ruined! A surgeon can reshape it."

/datum/wound/facial/disfigurement/nose
	check_tip = "My nose has been cut away! A surgeon can restore it."

/datum/wound/cbt
	check_tip = "A crushing, sickening blow to the groin. Rest and medicine will ease it."

/datum/wound/sunder
	check_tip = "Silver has sundered my flesh! It must heal with medicine, rest or miracles."

/datum/wound/sunder/chest
	check_tip = "Silver has sundered the lux in my chest and it bleeds without end! Only potions or miracles will close it."

/datum/wound/sunder/head
	check_tip = "Silver has sundered my head and it bleeds without end! Only potions or miracles will close it."

/datum/wound/grievous
	check_tip = "My neck is half severed! It must be sewn shut before another blow takes my head."

/datum/wound/slime/knockout
	check_tip = "My body has ruptured! Rest will knit it back together."

/datum/wound/slime/paralyze
	check_tip = "My body has shattered and will not move! Rest will knit it back together."

/datum/wound/scarring
	check_tip = "Torn, scarred flesh hobbles the limb. Medicine or miracles may heal it."

/datum/wound/flesh_graft
	check_tip = "Fresh flesh has been grafted onto the bone. It must still be sewn into place."

/datum/wound/lethal/brain_penetration
	check_tip = "Something has pierced my brain! A surgeon must tend it, or potions or miracles must heal it, quickly!"

/datum/wound/lethal/heart_penetration
	check_tip = "My heart is pierced and failing! Stitches will not save me. A surgeon must tend it, or potions or miracles must heal it, quickly!"

/datum/wound/lethal/lung_penetration
	check_tip = "My lung is pierced and filling with blood! A surgeon must tend it, or potions or miracles must heal it, quickly!"

/datum/wound/lethal/liver_penetration
	check_tip = "My liver is pierced and bleeding inside me! A surgeon must tend it, or potions or miracles must heal it, quickly!"

/datum/wound/lethal/stomach_penetration
	check_tip = "My stomach is pierced and bleeding inside me! A surgeon must tend it, or potions or miracles must heal it, quickly!"
