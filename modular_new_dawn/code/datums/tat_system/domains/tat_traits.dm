/mob/living/carbon/human
	var/tat_pliant_title

/mob/living/carbon/human/get_role_title()
	return tat_pliant_title || ..()

/datum/tat_traits
	var/datum/tat_build/owner_build
	var/list/selected = list()

/datum/tat_traits/New(datum/tat_build/B)
	. = ..()
	owner_build = B

/datum/tat_traits/Destroy()
	owner_build = null
	return ..()

/datum/tat_traits/proc/reset()
	selected = list()

/datum/tat_traits/proc/get_entry(trait_id)
	return GLOB.tat_available_traits[trait_id]

/datum/tat_traits/proc/get_base_cost(trait_id)
	return get_entry(trait_id)["cost"]

/datum/tat_traits/proc/has_trait(trait_id)
	if(trait_id in selected)
		return TRUE
	return GLOB.tat_role_choice_effective_traits[owner_build.directions.role_choice] == trait_id

/datum/tat_traits/proc/has_divine_trait()
	return length(selected & list(TAT_TRAIT_DIVINE_INITIATE, TAT_TRAIT_DIVINE_BOON_1, TAT_TRAIT_DIVINE_BOON_2, TAT_TRAIT_DIVINE_BOON_3))

/datum/tat_traits/proc/get_external_traits()
	var/list/traits = owner_build.owner_preferences.pref_species?.inherent_traits?.Copy() || list()
	var/list/virtues = owner_build.get_active_virtues()
	if(owner_build.owner_preferences.virtue_origin)
		virtues |= owner_build.owner_preferences.virtue_origin
	for(var/datum/virtue/virtue as anything in virtues)
		traits |= virtue.added_traits
		for(var/virtue_type in GLOB.tat_virtue_choice_trait_rules)
			if(!istype(virtue, virtue_type))
				continue
			for(var/choice in virtue.picked_choices)
				var/list/choice_traits = GLOB.tat_virtue_choice_trait_rules[virtue_type][choice]
				if(choice_traits)
					traits |= choice_traits

	var/list/result = list()
	for(var/trait_id in traits)
		result[trait_id] = TRUE
	return result

/datum/tat_traits/proc/can_add_trait(trait_id)
	if((trait_id in selected) || !owner_build.directions.get_trait_rule(trait_id) || !get_entry(trait_id))
		return FALSE
	return !owner_build.directions.get_trait_block_reason(trait_id)

/datum/tat_traits/proc/add_trait(trait_id)
	if(!can_add_trait(trait_id))
		return FALSE
	selected += trait_id
	return TRUE

/datum/tat_traits/proc/remove_trait(trait_id)
	if(!(trait_id in selected))
		return FALSE
	selected -= trait_id
	return TRUE

/datum/tat_traits/proc/get_negative_trait_bonus(trait_id)
	if(owner_build.directions.get_trait_direction(trait_id) != TAT_DIRECTION_ORDINARY)
		return 0
	return clamp(-get_base_cost(trait_id), 0, TAT_NEGATIVE_DIRECTION_POINT_CAP)

/datum/tat_traits/proc/get_bonus_direction_points()
	var/negative_bonus = 0
	var/rule_bonus = 0
	for(var/trait_id in selected)
		negative_bonus += get_negative_trait_bonus(trait_id)
		rule_bonus += GLOB.tat_trait_direction_point_rules[trait_id]
	return min(negative_bonus, TAT_NEGATIVE_DIRECTION_POINT_CAP) + rule_bonus

/datum/tat_traits/proc/get_bonus_stat_points()
	. = 0
	for(var/trait_id in selected)
		. += GLOB.tat_trait_stat_point_rules[trait_id]

/datum/tat_traits/proc/get_bonus_item_points()
	. = 0
	for(var/trait_id in selected)
		. += GLOB.tat_trait_item_point_rules[trait_id]

/datum/tat_traits/proc/get_bonus_skill_domain_points(domain)
	. = 0
	for(var/trait_id in selected)
		. += GLOB.tat_trait_skill_point_rules[trait_id]?[domain]

/datum/tat_traits/proc/get_ranged_synergy_value(skill_type)
	var/synergy_trait
	switch(skill_type)
		if(/datum/skill/combat/bows)
			synergy_trait = TAT_TRAIT_RANGED_SYNERGY_BOWS
		if(/datum/skill/combat/crossbows)
			synergy_trait = TAT_TRAIT_RANGED_SYNERGY_CROSSBOWS
		if(/datum/skill/combat/slings)
			synergy_trait = TAT_TRAIT_RANGED_SYNERGY_SLINGS
	if(!synergy_trait || !has_trait(synergy_trait))
		return 0
	return owner_build.directions.get_points(TAT_DIRECTION_RANGED)

/datum/tat_traits/proc/get_bonus_skill_value(skill_type)
	. = get_ranged_synergy_value(skill_type)
	for(var/trait_id in selected)
		. += GLOB.tat_trait_skill_bonus_rules[trait_id]?[skill_type]

	switch(skill_type)
		if(/datum/skill/magic/arcane)
			if(has_trait(TAT_TRAIT_SPELLBLADE) || has_trait(TRAIT_ARCYNE))
				. += 3
			if(has_trait(TAT_TRAIT_MAGE_INITIATE) && !has_trait(TAT_TRAIT_SPELLBLADE))
				. += 1
		if(/datum/skill/combat/arcyne)
			if(has_trait(TAT_TRAIT_SPELLBLADE))
				. += 2
		if(/datum/skill/misc/reading)
			if(has_trait(TAT_TRAIT_MAGE_INITIATE))
				. += min(4, owner_build.directions.get_points(TAT_DIRECTION_MAGIC))

/datum/tat_traits/proc/get_skill_cap_bonus_value(skill_type)
	. = 0
	var/list/active_traits = get_external_traits()
	for(var/trait_id in GLOB.tat_trait_skill_cap_bonus_rules)
		var/cap = GLOB.tat_trait_skill_cap_bonus_rules[trait_id][skill_type]
		if(!cap)
			continue
		if((trait_id in selected) || active_traits[trait_id])
			. = max(., cap)
		else
			. = max(., TAT_SKILL_NONCOMBAT_CAP_UNTRAITED)

/datum/tat_traits/proc/get_skill_cost_discount(skill_type)
	if(ispath(skill_type, /datum/skill/combat))
		return 0

	var/is_misc = ispath(skill_type, /datum/skill/misc)
	var/is_work = ispath(skill_type, /datum/skill/craft) || ispath(skill_type, /datum/skill/labor)
	if(has_trait(TAT_TRAIT_RESIDENT) && (is_misc || is_work))
		return 1
	if(is_misc && has_trait(TAT_TRAIT_MASTER_OF_WANDERING))
		if(owner_build.directions.foundation == TAT_FOUNDATION_WANDERER)
			return 2
		return 1
	if(is_work && has_trait(TRAIT_SELF_SUSTENANCE))
		return 1
	if(skill_type == /datum/skill/magic/arcane && has_trait(TRAIT_ARCYNE))
		return 1

	for(var/trait_id in selected)
		if(skill_type in GLOB.tat_trait_skill_discount_rules[trait_id])
			return 1
	return 0

/datum/tat_traits/proc/sanitize()
	for(var/trait_id in selected)
		var/direction = owner_build.directions.get_trait_direction(trait_id)
		if(owner_build.directions.trait_requirements_met(trait_id) && owner_build.directions.get_remaining_trait_points(direction) >= 0)
			continue
		selected -= trait_id
		return TRUE
	return FALSE

/datum/tat_traits/proc/import_from_list(list/data)
	if(!islist(data))
		return
	for(var/trait_id in data)
		if(!istext(trait_id) || !get_entry(trait_id) || !owner_build.directions.get_trait_rule(trait_id))
			continue
		selected |= trait_id

/datum/tat_traits/proc/get_divine_tier()
	. = CLERIC_T0
	for(var/trait_id in list(TAT_TRAIT_DIVINE_BOON_1, TAT_TRAIT_DIVINE_BOON_2, TAT_TRAIT_DIVINE_BOON_3))
		if(has_trait(trait_id))
			.++

/datum/tat_traits/proc/get_divine_devotion_limit(cleric_tier)
	var/cap_offset = has_trait(TAT_TRAIT_RESIDENT) ? 10 : 20
	switch(cleric_tier)
		if(CLERIC_T3)
			return max(CLERIC_REQ_2, CLERIC_REQ_3 - cap_offset)
		if(CLERIC_T2)
			return max(CLERIC_REQ_1, CLERIC_REQ_2 - cap_offset)
	return max(CLERIC_REQ_0, CLERIC_REQ_1 - cap_offset)

/datum/tat_traits/proc/build_mage_aspects(bonus_utilities = 0)
	var/minor = 1
	if(has_trait(TAT_TRAIT_MAGE_MINOR_SLOT_1))
		minor++
	if(has_trait(TAT_TRAIT_MAGE_MINOR_SLOT_2))
		minor++
	var/utilities = 3 + bonus_utilities
	if(has_trait(TAT_TRAIT_MAGE_UTILITY_SLOT))
		utilities++
	return list("mastery" = FALSE, "major" = has_trait(TAT_TRAIT_MAGE_MAJOR_SLOT), "minor" = minor, "utilities" = utilities, "ward" = TRUE)

/datum/tat_traits/proc/setup_mage_aspects(mob/living/carbon/human/H, list/aspects)
	var/list/current_aspects = H.mind.mage_aspect_config
	for(var/aspect in current_aspects)
		aspects[aspect] = max(aspects[aspect], current_aspects[aspect])
	H.mind.setup_mage_aspects(aspects)

/datum/tat_traits/proc/apply_resident_package(mob/living/carbon/human/H)
	ADD_TRAIT(H, TRAIT_RESIDENT, TAT_TRAIT_SOURCE)
	if(H in SStreasury.bank_accounts)
		SStreasury.give_money_account(ECONOMIC_LOWER_MIDDLE_CLASS, H, "Savings.")
	else
		SStreasury.create_bank_account(H, ECONOMIC_LOWER_MIDDLE_CLASS)
	H.adjust_skillrank_up_to(/datum/skill/misc/reading, SKILL_LEVEL_JOURNEYMAN, TRUE)

	if(owner_build.skills.get_total_value(/datum/skill/misc/medicine) > SKILL_LEVEL_JOURNEYMAN)
		owner_build.grant_spell(H, /obj/effect/proc_holder/spell/invoked/diagnose/secular)
	if(owner_build.skills.get_total_value(/datum/skill/misc/hunting) > SKILL_LEVEL_JOURNEYMAN)
		owner_build.grant_spell(H, /obj/effect/proc_holder/spell/self/run_for_it)
	if(owner_build.skills.get_total_value(/datum/skill/craft/ceramics) > SKILL_LEVEL_JOURNEYMAN)
		owner_build.grant_spell(H, /obj/effect/proc_holder/spell/invoked/digclay)
	if(owner_build.skills.get_total_value(/datum/skill/labor/mining) > SKILL_LEVEL_JOURNEYMAN)
		H.AddComponent(/datum/component/ore_sight)

/datum/tat_traits/proc/apply_divine_package(mob/living/carbon/human/H)
	var/cleric_tier = get_divine_tier()
	var/passive_gain = cleric_tier >= CLERIC_T1 ? CLERIC_REGEN_MINOR : CLERIC_REGEN_WITCH
	var/datum/devotion/devotion = new /datum/devotion(H, H.patron)
	devotion.grant_miracles(H, cleric_tier = cleric_tier, passive_gain = passive_gain, devotion_limit = get_divine_devotion_limit(cleric_tier))
	H.adjust_skillrank_up_to(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)

	switch(H.patron?.type)
		if(/datum/patron/divine/abyssor)
			H.grant_language(/datum/language/abyssal)
		if(/datum/patron/divine/xylix)
			H.grant_language(/datum/language/tricksterscant)
		if(/datum/patron/inhumen/zizo)
			if(cleric_tier >= CLERIC_T2)
				H.grant_language(/datum/language/undead)
				owner_build.grant_spell(H, /datum/action/cooldown/spell/minion_order)
			else
				H.remove_language(/datum/language/undead)

	if(!has_trait(TAT_TRAIT_DIVINE_BLAST))
		return
	if(istype(H.patron, /datum/patron/inhumen))
		owner_build.grant_spell(H, /datum/action/cooldown/spell/projectile/divine_bolt/inhumen)
	else
		owner_build.grant_spell(H, /datum/action/cooldown/spell/projectile/divine_bolt)

/datum/tat_traits/proc/has_abyssor_paths(mob/living/carbon/human/H)
	return istype(H.patron, /datum/patron/divine/abyssor) && get_divine_tier() >= CLERIC_T1

/datum/tat_traits/proc/apply_mage_package(mob/living/carbon/human/H)
	ADD_TRAIT(H, TRAIT_ARCYNE, TAT_TRAIT_SOURCE)
	setup_mage_aspects(H, build_mage_aspects(owner_build.skills.get_total_value(/datum/skill/magic/arcane)))

/datum/tat_traits/proc/get_available_witch_paths()
	var/list/paths = list()
	var/magic_points = owner_build.directions.get_points(TAT_DIRECTION_MAGIC)
	var/miracle_points = owner_build.directions.get_points(TAT_DIRECTION_MIRACLES)
	if(magic_points >= 2)
		paths += TAT_WITCH_PATH_OLD_MAGICK
	if(miracle_points >= 2)
		paths += TAT_WITCH_PATH_GODSBLOOD
	if(magic_points >= 1 && miracle_points >= 1)
		paths += TAT_WITCH_PATH_MYSTAGOGUE
	return paths

/datum/tat_traits/proc/apply_witch_magic(mob/living/carbon/human/H, list/aspects)
	ADD_TRAIT(H, TRAIT_ARCYNE, TAT_TRAIT_SOURCE)
	H.adjust_skillrank_up_to(/datum/skill/magic/arcane, SKILL_LEVEL_NOVICE, TRUE)
	setup_mage_aspects(H, aspects)

/datum/tat_traits/proc/apply_witch_miracles(mob/living/carbon/human/H, cleric_tier, passive_gain, devotion_limit)
	if(H.devotion)
		if(H.devotion.level >= cleric_tier)
			return
		qdel(H.devotion)
	var/datum/devotion/devotion = new /datum/devotion(H, H.patron)
	H.adjust_skillrank_up_to(/datum/skill/magic/holy, SKILL_LEVEL_NOVICE, TRUE)
	devotion.grant_miracles(H, cleric_tier = cleric_tier, passive_gain = passive_gain, devotion_limit = devotion_limit)
	devotion.max_devotion *= 0.5

/datum/tat_traits/proc/choose_witch_cantrip(mob/living/carbon/human/H)
	var/datum/class_choice/cantrip/cantrip = new
	var/choice = tgui_input_list(H, "Choose your cantrip.", cantrip.desc, cantrip.options) || cantrip.options[1]
	for(var/spell_type in cantrip.options[choice]["spells"])
		owner_build.grant_spell(H, spell_type)

/datum/tat_traits/proc/apply_witch_path(mob/living/carbon/human/H)
	var/list/paths = get_available_witch_paths()
	if(!length(paths))
		return
	var/path_choice = paths[1]
	if(length(paths) > 1)
		path_choice = tgui_input_list(H, "How do your powers manifest?", "THE OLD WAYS", paths) || paths[1]

	switch(path_choice)
		if(TAT_WITCH_PATH_OLD_MAGICK)
			apply_witch_magic(H, list("mastery" = FALSE, "major" = 1, "minor" = 1, "utilities" = 5, "ward" = TRUE))
		if(TAT_WITCH_PATH_GODSBLOOD)
			apply_witch_miracles(H, CLERIC_T2, CLERIC_REGEN_WITCH, CLERIC_REQ_2)
		if(TAT_WITCH_PATH_MYSTAGOGUE)
			apply_witch_miracles(H, CLERIC_T1, CLERIC_REGEN_MINOR, CLERIC_REQ_1)
			apply_witch_magic(H, list("mastery" = FALSE, "major" = 0, "minor" = 1, "utilities" = 3))
			choose_witch_cantrip(H)

/datum/tat_traits/proc/apply_witch_shapeshift(mob/living/carbon/human/H)
	var/static/list/shapeshifts = list(
		"Zad" = /obj/effect/proc_holder/spell/targeted/shapeshift/witch/crow,
		"Cat" = /obj/effect/proc_holder/spell/targeted/shapeshift/witch/cat,
		"Cat (Black)" = /obj/effect/proc_holder/spell/targeted/shapeshift/witch/cat/black,
		"Bat" = /obj/effect/proc_holder/spell/targeted/shapeshift/witch/bat,
		"Lesser Volf" = /obj/effect/proc_holder/spell/targeted/shapeshift/witch/lesser_wolf,
		"Cabbit" = /obj/effect/proc_holder/spell/targeted/shapeshift/witch/cabbit,
		"Small Rous" = /obj/effect/proc_holder/spell/targeted/shapeshift/witch/rous,
		"Lesser Venard" = /obj/effect/proc_holder/spell/targeted/shapeshift/witch/lesser_vernard,
	)
	var/choice = tgui_input_list(H, "What form does your second skin take?", "THE OLD WAYS", shapeshifts) || "Zad"
	owner_build.grant_spell(H, shapeshifts[choice])

/datum/tat_traits/proc/apply_spellblade_package(mob/living/carbon/human/H)
	to_chat(H, span_warning("You start with Bind Weapon. Remember to Bind your weapon so you can use your abilities and build up Arcyne Momentum."))
	var/static/list/specializations = list(
		"Blade" = list(
			/datum/action/cooldown/spell/caedo,
			/datum/action/cooldown/spell/air_strike,
			/datum/action/cooldown/spell/leyline_anchor,
			/datum/action/cooldown/spell/blade_storm,
		),
		"Phalangite" = list(
			/datum/action/cooldown/spell/azurean_phalanx,
			/datum/action/cooldown/spell/projectile/azurean_pilum,
			/datum/action/cooldown/spell/advance,
			/datum/action/cooldown/spell/gate_of_reckoning,
		),
		"Macebearer" = list(
			/datum/action/cooldown/spell/telegraphed_strike/spellblade/shatter,
			/datum/action/cooldown/spell/telegraphed_strike/spellblade/aftershock,
			/datum/action/cooldown/spell/charge,
			/datum/action/cooldown/spell/cataclysm,
		),
	)
	var/choice = tgui_input_list(H, "Who are you?", "The spellblade specialization", specializations) || "Blade"
	H.apply_status_effect(/datum/status_effect/buff/arcyne_momentum)
	var/datum/status_effect/buff/arcyne_momentum/momentum = H.has_status_effect(/datum/status_effect/buff/arcyne_momentum)
	momentum.chant = LOWER_TEXT(choice)
	setup_mage_aspects(H, build_mage_aspects())
	for(var/spell_type in specializations[choice])
		owner_build.grant_spell(H, spell_type)
	owner_build.grant_spell(H, /datum/action/cooldown/spell/recall_weapon)
	owner_build.grant_spell(H, /datum/action/cooldown/spell/empower_weapon)
	owner_build.grant_spell(H, /datum/action/cooldown/spell/bind_weapon)
	owner_build.grant_spell(H, /datum/action/cooldown/spell/mending)

/datum/tat_traits/proc/apply_spellfist_package(mob/living/carbon/human/H)
	to_chat(H, span_warning("You channel arcyne momentum through your fists. Build momentum with unarmed strikes, then release it through Spellfist techniques."))
	setup_mage_aspects(H, build_mage_aspects())
	owner_build.grant_spell(H, /datum/action/cooldown/spell/fist_of_psydon)
	owner_build.grant_spell(H, /datum/action/cooldown/spell/grasp_of_psydon)
	owner_build.grant_spell(H, /datum/action/cooldown/spell/blink/shadowstep)
	owner_build.grant_spell(H, /datum/action/cooldown/spell/storm_of_psydon)
	owner_build.grant_spell(H, /datum/action/cooldown/spell/empower_weapon)
	owner_build.grant_spell(H, /datum/action/cooldown/spell/mending)

	H.apply_status_effect(/datum/status_effect/buff/arcyne_momentum)
	var/datum/status_effect/buff/arcyne_momentum/momentum = H.has_status_effect(/datum/status_effect/buff/arcyne_momentum)
	momentum.set_chant("unarmed")

/datum/tat_traits/proc/apply_skin_packages(mob/living/carbon/human/H)
	if(has_trait(TAT_TRAIT_SAVAGE_SKIN))
		if(has_trait(TAT_TRAIT_WANTED))
			owner_build.items.spawn_item_to_exact_slot_or_bag(H, /obj/item/clothing/suit/roguetown/armor/manual/resting/chest/berzerker, SLOT_ARMOR)
			owner_build.items.spawn_item_to_exact_slot_or_bag(H, /obj/item/clothing/suit/roguetown/armor/manual/resting/body/berzerker, SLOT_SHIRT)
		else
			owner_build.items.spawn_item_to_exact_slot_or_bag(H, /obj/item/clothing/suit/roguetown/armor/manual/resting/chest/barbarian, SLOT_ARMOR)
			owner_build.items.spawn_item_to_exact_slot_or_bag(H, /obj/item/clothing/suit/roguetown/armor/manual/pushups/barbarian, SLOT_SHIRT)
	if(has_trait(TAT_TRAIT_BODYBUILDER_SKIN))
		owner_build.items.spawn_item_to_exact_slot_or_bag(H, /obj/item/clothing/suit/roguetown/armor/manual/tool/needle/body/disciple, SLOT_ARMOR)

/datum/tat_traits/proc/apply_polyglot_package(mob/living/carbon/human/H)
	var/static/list/languages = list(
		/datum/language/elvish,
		/datum/language/dwarvish,
		/datum/language/orcish,
		/datum/language/hellspeak,
		/datum/language/draconic,
		/datum/language/raneshi,
		/datum/language/grenzelhoftian,
		/datum/language/kazengunese,
		/datum/language/lingyuese,
		/datum/language/etruscan,
		/datum/language/gronnic,
		/datum/language/otavan,
		/datum/language/aavnic,
		/datum/language/undercommon,
	)
	var/list/choices = list()
	for(var/datum/language/language as anything in languages)
		if(!H.has_language(language))
			choices[initial(language.name)] = language
	if(!length(choices))
		to_chat(H, span_notice("I already know every language my Polyglot training could teach me."))
		return

	var/choice = tgui_input_list(H, "Choose one additional language to learn.", "Polyglot", choices)
	if(!choice)
		return
	H.grant_language(choices[choice])
	to_chat(H, span_notice("My Polyglot training lets me speak [choice]."))

/datum/tat_traits/proc/apply_instant_to_human(mob/living/carbon/human/H)
	for(var/trait_id in selected)
		if(copytext(trait_id, 1, 5) != "tat_")
			ADD_TRAIT(H, trait_id, TAT_TRAIT_SOURCE)

	if(has_trait(TAT_TRAIT_RESIDENT))
		apply_resident_package(H)
	if(has_trait(TAT_TRAIT_SPELLBLADE))
		ADD_TRAIT(H, TRAIT_ARCYNE, TAT_TRAIT_SOURCE)
	if(has_trait(TAT_TRAIT_SPELLFIST))
		ADD_TRAIT(H, TRAIT_ARCYNE, TAT_TRAIT_SOURCE)
		ADD_TRAIT(H, TRAIT_CIVILIZEDBARBARIAN, TAT_TRAIT_SOURCE)
	if(has_trait(TAT_TRAIT_BARDIC_INSPIRATION_T1) || has_trait(TAT_TRAIT_BARDIC_INSPIRATION_T2))
		var/datum/inspiration/inspiration = H.inspiration || new /datum/inspiration(H)
		inspiration.grant_inspiration(H, has_trait(TAT_TRAIT_BARDIC_INSPIRATION_T2) ? BARD_T2 : BARD_T1)
	if(has_trait(TAT_TRAIT_PARTY_LEADER))
		H.LoadComponent(/datum/component/tat_party_leader)
	if(has_trait(TAT_TRAIT_SAVAGE_RAGE) || has_trait(TAT_TRAIT_BERSERKER_RAGE))
		owner_build.grant_spell(H, /datum/action/cooldown/spell/rage)
	if(has_trait(TAT_TRAIT_BERSERKER_RAGE))
		ADD_TRAIT(H, TRAIT_RAGE, TAT_TRAIT_SOURCE)
	if(has_trait(TAT_TRAIT_WANTED))
		ADD_TRAIT(H, TRAIT_OUTLAW, TAT_TRAIT_SOURCE)
		ADD_TRAIT(H, TRAIT_HERESIARCH, TAT_TRAIT_SOURCE)
		ADD_TRAIT(H, TRAIT_ZURCH, TAT_TRAIT_SOURCE)
	if(has_trait(TAT_TRAIT_HERETIC))
		GLOB.excommunicated_players += H.real_name
	if(has_trait(TAT_TRAIT_DIVINE_INITIATE) && !has_abyssor_paths(H))
		apply_divine_package(H)
	if(has_trait(TAT_TRAIT_MAGE_INITIATE))
		apply_mage_package(H)
	if(has_trait(TAT_TRAIT_ACCURSED))
		H.mind.AddComponent(/datum/component/night_form)
	if(has_trait(TAT_TRAIT_WITCH_INITIATE))
		ADD_TRAIT(H, TRAIT_WITCH, TAT_TRAIT_SOURCE)
		ADD_TRAIT(H, TRAIT_DEATHSIGHT, TAT_TRAIT_SOURCE)
	if(has_trait(TAT_TRAIT_SADDLEBORN))
		ADD_TRAIT(H, TRAIT_EQUESTRIAN, TAT_TRAIT_SOURCE)
		owner_build.grant_spell(H, /obj/effect/proc_holder/spell/self/choose_riding_virtue_mount)
	apply_skin_packages(H)

/datum/tat_traits/proc/apply_deferred_to_human(mob/living/carbon/human/H)
	if(has_trait(TAT_TRAIT_DIVINE_INITIATE) && has_abyssor_paths(H))
		apply_divine_package(H)
	if(has_trait(TAT_TRAIT_SPELLFIST))
		apply_spellfist_package(H)
	if(has_trait(TAT_TRAIT_SPELLBLADE))
		apply_spellblade_package(H)
	if(has_trait(TAT_TRAIT_WANTED))
		wretch_select_bounty(H)
	if(has_trait(TAT_TRAIT_WITCH_INITIATE))
		apply_witch_path(H)
		apply_witch_shapeshift(H)
	if(has_trait(TAT_TRAIT_POLYGLOT))
		apply_polyglot_package(H)
	apply_pliant_title(H)
