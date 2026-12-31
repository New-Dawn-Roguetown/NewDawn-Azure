/mob/living/carbon/human
	var/datum/tat_build/active_tat_build

/datum/advclass/tat_class
	name = "Pliant Soul"
	tutorial = "A freeform class built from your active TAT build."
	outfit = /datum/outfit/job/roguetown/tat_class
	category_tags = list(CTAG_DISABLED)

/datum/advclass/tat_class/towner
	name = "Pliant Towner"
	tutorial = "A custom-built local resident of Psydonia. Your home, work, and place among the townfolk are defined by your active TAT build."
	category_tags = list(CTAG_TOWNER)

/datum/advclass/tat_class/trader
	name = "Pliant Trader"
	tutorial = "A custom-built traveler, supplier, artisan, or free tradesoul."
	category_tags = list(CTAG_TRADER)
	class_select_category = CLASS_CAT_TRADER

/datum/advclass/tat_class/adventurer
	name = "Pliant Adventurer"
	tutorial = "A custom-built wanderer-outlander, or dangerous free soul."
	category_tags = list(CTAG_ADVENTURER, CTAG_COURTAGENT)
	class_select_category = CLASS_CAT_NOMAD

/datum/advclass/tat_class/wretch
	name = "Pliant Wretch"
	tutorial = "A custom-built outlaw, a nightmare free soul."
	category_tags = list(CTAG_WRETCH)
	class_select_category = CLASS_CAT_NOMAD

/datum/job/roguetown/villager/New()
	job_subclasses += /datum/advclass/tat_class/towner
	return ..()

/datum/job/roguetown/trader/New()
	job_subclasses += /datum/advclass/tat_class/trader
	return ..()

/datum/job/roguetown/adventurer/New()
	job_subclasses += /datum/advclass/tat_class/adventurer
	return ..()

/datum/job/roguetown/wretch/New()
	job_subclasses += /datum/advclass/tat_class/wretch
	return ..()

/datum/outfit/job/roguetown/tat_class
	name = "Pliant Soul"

/datum/outfit/job/roguetown/tat_class/post_equip(mob/living/carbon/human/H, visualsOnly = FALSE)
	. = ..()
	if(visualsOnly || !H.mind || !H.client || H.active_tat_build)
		return

	var/datum/tat_build/build = H.client.prefs.tat_build.create_snapshot()
	if(length(build.get_validation_issues()))
		to_chat(H, span_warning("My TAT build exceeds its point budget and was not applied."))
		qdel(build)
		return

	H.active_tat_build = build
	build.apply_pre_client_to_human(H)
	addtimer(CALLBACK(src, PROC_REF(apply_tat_build_post_client), H), 1 SECONDS)

/datum/outfit/job/roguetown/tat_class/proc/apply_tat_build_post_client(mob/living/carbon/human/H)
	if(QDELETED(H))
		return
	if(!H.client)
		addtimer(CALLBACK(src, PROC_REF(apply_tat_build_post_client), H), 1 SECONDS)
		return
	H.active_tat_build.apply_post_client_to_human(H)
