GLOBAL_LIST_INIT(erp_kinks, build_erp_kinks())

/proc/build_erp_kinks()
	. = list()
	for(var/path in subtypesof(/datum/erp_kink))
		var/datum/erp_kink/kink = new path()
		.[kink.id] = kink

/datum/erp_kink
	var/id
	var/name
	var/description

/datum/erp_kink/proc/is_active(mob/living/carbon/human/owner, mob/living/carbon/human/partner, datum/erp_link/link)
	return FALSE

/datum/erp_kink/bondage
	id = "bondage"
	name = "Bondage"
	description = "Either of you is bound."

/datum/erp_kink/bondage/is_active(mob/living/carbon/human/owner, mob/living/carbon/human/partner, datum/erp_link/link)
	return owner.restrained() || partner.restrained()

/datum/erp_kink/domination
	id = "domination"
	name = "Domination"
	description = "Your partner is bound or yields while you lead."

/datum/erp_kink/domination/is_active(mob/living/carbon/human/owner, mob/living/carbon/human/partner, datum/erp_link/link)
	if(owner == partner || link.actor != owner)
		return FALSE
	return partner.restrained() || partner.is_yielding_to(owner)

/datum/erp_kink/submission
	id = "submission"
	name = "Submission"
	description = "You are bound or yield while your partner leads."

/datum/erp_kink/submission/is_active(mob/living/carbon/human/owner, mob/living/carbon/human/partner, datum/erp_link/link)
	if(owner == partner || link.actor == owner)
		return FALSE
	return owner.restrained() || owner.is_yielding_to(partner)

/datum/erp_kink/gentle
	id = "gentle"
	name = "Gentleness"
	description = "The act is both slow and gentle."

/datum/erp_kink/gentle/is_active(mob/living/carbon/human/owner, mob/living/carbon/human/partner, datum/erp_link/link)
	return link.force == SEX_FORCE_LOW && link.speed == SEX_SPEED_LOW

/datum/erp_kink/rough
	id = "rough"
	name = "Roughness"
	description = "The act is rough or quick."

/datum/erp_kink/rough/is_active(mob/living/carbon/human/owner, mob/living/carbon/human/partner, datum/erp_link/link)
	return link.force >= SEX_FORCE_HIGH || link.speed >= SEX_SPEED_HIGH

/datum/erp_kink/public
	id = "public"
	name = "Exposure"
	description = "Somebody outside the act is close enough to see."

/datum/erp_kink/public/is_active(mob/living/carbon/human/owner, mob/living/carbon/human/partner, datum/erp_link/link)
	for(var/mob/living/witness in view(5, owner))
		if(witness != owner && witness != partner && witness.client)
			return TRUE
	return FALSE
