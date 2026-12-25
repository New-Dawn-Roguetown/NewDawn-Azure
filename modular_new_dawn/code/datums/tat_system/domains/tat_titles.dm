/datum/tat_traits/proc/get_skill_title_score(list/skill_types, minimum)
	var/highest = 0
	var/total = 0
	for(var/skill_type in skill_types)
		var/value = owner_build.skills.get_total_value(skill_type)
		highest = max(highest, value)
		total += value
	if(highest < minimum)
		return 0
	return total

/datum/tat_traits/proc/get_pliant_titles()
	var/static/list/skill_titles = list(
		"Sellsword" = list(/datum/skill/combat/swords, /datum/skill/combat/knives, /datum/skill/combat/maces, /datum/skill/combat/axes, /datum/skill/combat/polearms, /datum/skill/combat/whipsflails, /datum/skill/combat/staves, /datum/skill/combat/shields),
		"Archer" = list(/datum/skill/combat/bows, /datum/skill/combat/crossbows, /datum/skill/combat/slings),
		"Pugilist" = list(/datum/skill/combat/unarmed, /datum/skill/combat/wrestling),
		"Hunter" = list(/datum/skill/misc/hunting, /datum/skill/misc/tracking, /datum/skill/labor/butchering, /datum/skill/combat/bows, /datum/skill/combat/crossbows),
		"Forester" = list(/datum/skill/labor/lumberjacking, /datum/skill/misc/tracking, /datum/skill/misc/climbing, /datum/skill/misc/athletics),
		"Miner" = list(/datum/skill/labor/mining, /datum/skill/craft/smelting, /datum/skill/craft/masonry),
		"Farmer" = list(/datum/skill/labor/farming, /datum/skill/craft/cooking),
		"Fisher" = list(/datum/skill/labor/fishing, /datum/skill/craft/cooking),
		"Cook" = list(/datum/skill/craft/cooking, /datum/skill/labor/fishing, /datum/skill/labor/butchering),
		"Blacksmith" = list(/datum/skill/craft/blacksmithing, /datum/skill/craft/weaponsmithing, /datum/skill/craft/armorsmithing, /datum/skill/craft/smelting),
		"Tailor" = list(/datum/skill/craft/sewing, /datum/skill/craft/tanning),
		"Carpenter" = list(/datum/skill/craft/carpentry, /datum/skill/craft/masonry, /datum/skill/craft/crafting),
		"Engineer" = list(/datum/skill/craft/engineering, /datum/skill/craft/traps, /datum/skill/craft/carpentry),
		"Alchemist" = list(/datum/skill/craft/alchemy, /datum/skill/misc/medicine, /datum/skill/misc/reading),
		"Physician" = list(/datum/skill/misc/medicine, /datum/skill/craft/alchemy, /datum/skill/misc/reading),
		"Scholar" = list(/datum/skill/misc/reading, /datum/skill/magic/arcane, /datum/skill/magic/holy, /datum/skill/magic/druidic),
		"Bard" = list(/datum/skill/misc/music, /datum/skill/misc/reading),
		"Rogue" = list(/datum/skill/misc/sneaking, /datum/skill/misc/lockpicking),
		"Scout" = list(/datum/skill/misc/athletics, /datum/skill/misc/climbing, /datum/skill/misc/swimming, /datum/skill/misc/riding, /datum/skill/misc/tracking),
	)
	var/static/list/magic_titles = list(
		"Acolyte" = list(/datum/skill/magic/holy),
		"Mage" = list(/datum/skill/magic/arcane),
		"Druid" = list(/datum/skill/magic/druidic),
	)

	var/list/scores = list()
	for(var/title in skill_titles)
		scores[title] = get_skill_title_score(skill_titles[title], SKILL_LEVEL_JOURNEYMAN)
	for(var/title in magic_titles)
		scores[title] = get_skill_title_score(magic_titles[title], SKILL_LEVEL_NOVICE)
	sortTim(scores, GLOBAL_PROC_REF(cmp_numeric_dsc), TRUE)

	var/list/titles = list()
	if(has_trait(TAT_TRAIT_WITCH_INITIATE))
		titles += "Witch"
	if(has_trait(TAT_TRAIT_SPELLBLADE))
		titles += "Spellblade"
	if(has_trait(TAT_TRAIT_SPELLFIST))
		titles += "Spellfist"
	if(has_trait(TAT_TRAIT_BARDIC_INSPIRATION_T1) || has_trait(TAT_TRAIT_BARDIC_INSPIRATION_T2))
		titles += "Minstrel"
	for(var/title in scores)
		if(scores[title] > 0)
			titles += title
	return titles

/datum/tat_traits/proc/get_pliant_prefix()
	switch(owner_build.directions.role_choice)
		if(TAT_ROLE_CHOICE_TOWNER)
			return "Local Pliant"
		if(TAT_ROLE_CHOICE_ADVENTURER)
			return "Wandering Pliant"
	return "Straying Pliant"

/datum/tat_traits/proc/choose_pliant_title(mob/living/carbon/human/H, list/titles)
	if(length(titles) <= 1)
		return titles[1]
	return tgui_input_list(H, "Choose which class title should be used for your Pliant identity.", "CHOOSE YOUR CLASS", titles) || titles[1]

/datum/tat_traits/proc/rename_pliant_title(mob/living/carbon/human/H, title)
	var/title_choice = "Use selected class ([title])"
	var/slot_choice = "Use active TAT slot ([owner_build.get_active_tat_slot_name()])"
	var/input_choice = "Input class name"
	var/choice = tgui_input_list(H, "Choose how your displayed class name should be written.", "CHOOSE YOUR DESTINY", list(title_choice, slot_choice, input_choice))
	if(choice == slot_choice)
		return owner_build.get_active_tat_slot_name()
	if(choice == input_choice)
		return trim(tgui_input_text(H, "What is the name of your destiny?", "YOUR CLASS NAME", max_length = TAT_NAME_LENGTH, encode = FALSE)) || title
	return title

/datum/tat_traits/proc/apply_resident_advclass(mob/living/carbon/human/H, title)
	var/static/list/title_advclasses = list(
		"Blacksmith" = /datum/advclass/blacksmith,
		"Miner" = /datum/advclass/miner,
		"Hunter" = /datum/advclass/hunter,
		"Fisher" = /datum/advclass/fisher,
		"Tailor" = /datum/advclass/seamstress,
		"Carpenter" = /datum/advclass/woodworker,
		"Cook" = /datum/advclass/cook,
		"Physician" = /datum/advclass/physician,
		"Rogue" = /datum/advclass/rogue,
		"Witch" = /datum/advclass/witch,
	)
	H.advjob = title
	var/advclass_type = title_advclasses[title]
	if(!advclass_type)
		return
	for(var/datum/advclass/advclass as anything in SSrole_class_handler.sorted_class_categories[CTAG_ALLCLASS])
		if(advclass.type != advclass_type)
			continue
		H.mind.picked_advclass = advclass
		H.advjob = advclass.name
		return

/datum/tat_traits/proc/apply_pliant_title(mob/living/carbon/human/H)
	var/is_resident = has_trait(TAT_TRAIT_RESIDENT)
	if(!is_resident && !has_trait(TAT_TRAIT_PLIANT_RENAME))
		return

	var/list/titles = get_pliant_titles()
	if(!length(titles))
		titles += "Towner"
	var/title = choose_pliant_title(H, titles)
	if(is_resident)
		apply_resident_advclass(H, title)
	if(has_trait(TAT_TRAIT_PLIANT_RENAME))
		title = html_encode(rename_pliant_title(H, title))
	H.tat_pliant_title = "[get_pliant_prefix()] [title]"
