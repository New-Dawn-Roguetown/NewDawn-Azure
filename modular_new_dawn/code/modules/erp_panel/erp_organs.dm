GLOBAL_LIST_INIT(erp_organs, build_erp_organs())

/proc/build_erp_organs()
	. = list()
	for(var/path in subtypesof(/datum/erp_organ))
		var/datum/erp_organ/organ = new path()
		.[organ.id] = organ

/datum/erp_organ
	var/id
	var/name
	var/zone
	var/slots = 1
	var/has_sensitivity = TRUE
	var/can_be_filled = FALSE

/datum/erp_organ/proc/exists(mob/living/carbon/human/owner)
	return TRUE

/datum/erp_organ/proc/get_slots(mob/living/carbon/human/owner)
	return slots

/datum/erp_organ/proc/get_free_slots(mob/living/carbon/human/owner, datum/erp_link/ignored_link)
	. = get_slots(owner)
	for(var/datum/erp_link/link as anything in GLOB.erp_links)
		if(link == ignored_link)
			continue
		if(link.actor == owner && link.action.actor_organ == id)
			.--
		if(link.target == owner && link.action.target_organ == id)
			.--
	return max(., 0)

/datum/erp_organ/mouth
	id = ERP_ORGAN_MOUTH
	name = "Mouth"
	zone = BODY_ZONE_PRECISE_MOUTH
	can_be_filled = TRUE

/datum/erp_organ/mouth/exists(mob/living/carbon/human/owner)
	return !!owner.has_mouth()

/datum/erp_organ/hands
	id = ERP_ORGAN_HANDS
	name = "Hands"
	slots = 2
	has_sensitivity = FALSE

/datum/erp_organ/hands/exists(mob/living/carbon/human/owner)
	return !!owner.has_hands()

/datum/erp_organ/breasts
	id = ERP_ORGAN_BREASTS
	name = "Breasts"
	zone = BODY_ZONE_CHEST
	slots = 2

/datum/erp_organ/breasts/exists(mob/living/carbon/human/owner)
	return !!owner.getorganslot(ORGAN_SLOT_BREASTS)

/datum/erp_organ/penis
	id = ERP_ORGAN_PENIS
	name = "Penis"
	zone = BODY_ZONE_PRECISE_GROIN

/datum/erp_organ/penis/exists(mob/living/carbon/human/owner)
	return !!owner.getorganslot(ORGAN_SLOT_PENIS)

/datum/erp_organ/penis/get_slots(mob/living/carbon/human/owner)
	var/obj/item/organ/penis/penis = owner.getorganslot(ORGAN_SLOT_PENIS)
	if(penis && (penis.penis_type in list(PENIS_TYPE_TAPERED_DOUBLE, PENIS_TYPE_TAPERED_DOUBLE_KNOTTED)))
		return 2
	return slots

/datum/erp_organ/vagina
	id = ERP_ORGAN_VAGINA
	name = "Vagina"
	zone = BODY_ZONE_PRECISE_GROIN
	can_be_filled = TRUE

/datum/erp_organ/vagina/exists(mob/living/carbon/human/owner)
	return !!owner.getorganslot(ORGAN_SLOT_VAGINA)

/datum/erp_organ/anus
	id = ERP_ORGAN_ANUS
	name = "Anus"
	zone = BODY_ZONE_PRECISE_GROIN
	can_be_filled = TRUE

/datum/erp_organ/legs
	id = ERP_ORGAN_LEGS
	name = "Legs"
	zone = BODY_ZONE_L_LEG

/datum/erp_organ/legs/exists(mob/living/carbon/human/owner)
	return owner.get_bodypart(BODY_ZONE_L_LEG) && owner.get_bodypart(BODY_ZONE_R_LEG)

/datum/erp_organ/tail
	id = ERP_ORGAN_TAIL
	name = "Tail"

/datum/erp_organ/tail/exists(mob/living/carbon/human/owner)
	return !!owner.getorganslot(ORGAN_SLOT_TAIL)

/datum/erp_organ/body
	id = ERP_ORGAN_BODY
	name = "Body"
	slots = 4
