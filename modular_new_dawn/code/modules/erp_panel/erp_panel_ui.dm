/datum/erp_panel/ui_state(mob/user)
	return GLOB.conscious_state

/datum/erp_panel/ui_status(mob/user, datum/ui_state/state)
	if(user != owner)
		return UI_CLOSE
	return ..()

/datum/erp_panel/ui_interact(mob/user, datum/tgui/ui)
	if(user != owner)
		return
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "ErpPanel", "Carnal Rites")
		ui.open()

/datum/erp_panel/ui_static_data(mob/user)
	var/list/organs = list()
	for(var/organ_id in GLOB.erp_organs)
		var/datum/erp_organ/organ = GLOB.erp_organs[organ_id]
		organs += list(list("id" = organ_id, "name" = organ.name))

	var/list/categories = list()
	var/list/category_names = ERP_CATEGORY_NAMES
	for(var/category_id in category_names)
		categories += list(list("id" = category_id, "name" = category_names[category_id]))

	var/list/actions = list()
	var/list/templates = list()
	for(var/action_id in GLOB.erp_actions)
		var/datum/erp_action/action = GLOB.erp_actions[action_id]
		actions += list(action.get_data())
		templates[action_id] = action.get_template_fields()

	var/datum/erp_profile/profile = get_profile()
	for(var/action_id in profile?.custom_actions)
		var/datum/erp_action/custom/action = profile.custom_actions[action_id]
		actions += list(action.get_data())

	return list(
		"organs" = organs,
		"categories" = categories,
		"actions" = actions,
		"templates" = templates,
		"speed_names" = list("Slow", "Steady", "Quick", "Unrelenting"),
		"force_names" = list("Gentle", "Firm", "Rough", "Brutal"),
		"limits" = list(
			"custom_actions" = ERP_MAX_CUSTOM_ACTIONS,
			"name" = ERP_MAX_ACTION_NAME,
			"message" = ERP_MAX_ACTION_MESSAGE,
			"arousal" = ERP_MAX_AROUSAL_GAIN,
			"pain" = ERP_MAX_PAIN,
			"sensitivity" = ERP_MAX_SENSITIVITY,
		),
	)

/datum/erp_panel/ui_data(mob/user)
	var/mob/living/carbon/human/partner = get_partner()
	var/datum/erp_profile/profile = get_profile()
	var/datum/erp_body/body = owner.get_erp_body()
	var/block_reason = get_erp_block_reason(owner, partner)
	var/list/arousal_data = list()
	SEND_SIGNAL(owner, COMSIG_SEX_GET_AROUSAL, arousal_data)

	return list(
		"actor_name" = "[owner]",
		"arousal" = get_arousal_percent(owner),
		"frozen" = !!arousal_data["frozen"],
		"partner" = get_partner_data(partner),
		"partners" = get_partners_data(),
		"block_reason" = block_reason,
		"speed" = speed,
		"force" = force,
		"finish_mode" = finish_mode,
		"hidden" = hidden,
		"moaning" = profile ? profile.moaning : TRUE,
		"has_penis" = !!owner.getorganslot(ORGAN_SLOT_PENIS),
		"climax_inside" = body.climax_inside,
		"erect_mode" = body.erect_mode,
		"can_knot" = owner.has_erp_knot() || partner.has_erp_knot(),
		"use_knot" = use_knot,
		"lying" = !!owner.lying,
		"action_states" = get_actions_data(partner, profile, block_reason),
		"links" = get_links_data(),
		"favourites" = profile ? profile.favourites : list(),
		"actor_organs" = get_organs_data(owner),
		"partner_organs" = get_organs_data(partner),
		"body" = get_body_data(body, profile),
		"kinks" = get_kinks_data(partner, profile),
	)

/datum/erp_panel/proc/get_arousal_percent(mob/living/carbon/human/character)
	var/list/arousal_data = list()
	SEND_SIGNAL(character, COMSIG_SEX_GET_AROUSAL, arousal_data)
	return clamp(round((arousal_data["arousal"] || 0) / ACTIVE_EJAC_THRESHOLD * 100), 0, 100)

/datum/erp_panel/proc/get_partner_data(mob/living/carbon/human/partner)
	var/is_self = partner == owner
	var/senses_arousal = !is_self && HAS_TRAIT(owner, TRAIT_EMPATH)
	return list(
		"ref" = REF(partner),
		"name" = is_self ? "Yourself" : "[partner]",
		"is_self" = is_self,
		"arousal" = senses_arousal ? get_arousal_percent(partner) : null,
		"yielding" = partner.is_yielding_to(owner),
		"yielded_to" = owner.is_yielding_to(partner),
	)

/datum/erp_panel/proc/get_partners_data()
	. = list(list("ref" = REF(owner), "name" = "Yourself"))
	for(var/datum/weakref/known_ref as anything in known_partners)
		var/mob/living/carbon/human/known = known_ref.resolve()
		if(!known)
			known_partners -= known_ref
			continue
		if(known in view(owner))
			. += list(list("ref" = REF(known), "name" = "[known]"))

/datum/erp_panel/proc/get_actions_data(mob/living/carbon/human/partner, datum/erp_profile/profile, block_reason)
	. = list()
	var/datum/erp_context/context = new(owner, partner)
	for(var/action_id in GLOB.erp_actions)
		add_action_data(., action_id, GLOB.erp_actions[action_id], context, block_reason)
	for(var/action_id in profile?.custom_actions)
		add_action_data(., action_id, profile.custom_actions[action_id], context, block_reason)

/datum/erp_panel/proc/add_action_data(list/data, action_id, datum/erp_action/action, datum/erp_context/context, block_reason)
	if(!action.is_visible(context.actor, context.target))
		return
	data[action_id] = block_reason || action.get_block_reason(context) || ""

/datum/erp_panel/proc/get_links_data()
	. = list()
	for(var/datum/erp_link/link as anything in get_erp_links_of(owner))
		. += list(list(
			"ref" = REF(link),
			"action" = link.action.get_id(),
			"name" = link.action.name,
			"own" = link.actor == owner,
			"other_name" = link.actor == link.target ? "Yourself" : "[link.actor == owner ? link.target : link.actor]",
			"actor_organ" = link.action.actor_organ,
			"target_organ" = link.action.target_organ,
			"speed" = link.speed,
			"force" = link.force,
			"finish_mode" = link.finish_mode,
		))

/datum/erp_panel/proc/get_organs_data(mob/living/carbon/human/character)
	. = list()
	for(var/organ_id in GLOB.erp_organs)
		var/datum/erp_organ/organ = GLOB.erp_organs[organ_id]
		if(!organ.exists(character))
			continue
		. += list(list(
			"id" = organ_id,
			"free" = organ.get_free_slots(character),
			"total" = organ.get_slots(character),
		))

/datum/erp_panel/proc/get_body_data(datum/erp_body/body, datum/erp_profile/profile)
	. = list()
	for(var/organ_id in GLOB.erp_organs)
		var/datum/erp_organ/organ = GLOB.erp_organs[organ_id]
		if(!organ.exists(owner))
			continue
		. += list(list(
			"id" = organ_id,
			"has_sensitivity" = organ.has_sensitivity,
			"sensitivity" = profile ? profile.get_sensitivity(organ_id) : 1,
			"soreness" = round(body.get_soreness(organ_id)),
			"can_be_filled" = organ.can_be_filled,
			"fullness" = round(body.get_fullness(organ_id)),
			"spill" = !!body.spill[organ_id],
		))

/datum/erp_panel/proc/get_kinks_data(mob/living/carbon/human/partner, datum/erp_profile/profile)
	. = list()
	var/datum/erp_profile/partner_profile = partner == owner ? null : partner.client?.prefs?.get_erp_profile()
	for(var/kink_id in GLOB.erp_kinks)
		var/datum/erp_kink/kink = GLOB.erp_kinks[kink_id]
		. += list(list(
			"id" = kink_id,
			"name" = kink.name,
			"description" = kink.description,
			"value" = profile?.kinks[kink_id] || ERP_KINK_NEUTRAL,
			"partner_value" = partner_profile?.kinks[kink_id],
		))

/datum/erp_panel/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	if(ui.user != owner || owner.stat != CONSCIOUS)
		return FALSE
	. = handle_scene_act(action, params) || handle_body_act(action, params) || handle_custom_act(action, params)
	if(.)
		SStgui.update_uis(src)

/datum/erp_panel/proc/handle_scene_act(action, list/params)
	switch(action)
		if("start_action")
			return start_action(params["id"])
		if("stop_all")
			stop_all()
			return TRUE
		if("stop_link")
			var/datum/erp_link/link = find_own_link(params["ref"])
			if(!link)
				return FALSE
			link.stop()
			return TRUE
		if("set_link_speed")
			var/datum/erp_link/link = find_own_link(params["ref"])
			return link?.set_speed(params["value"])
		if("set_link_force")
			var/datum/erp_link/link = find_own_link(params["ref"])
			return link?.set_force(params["value"])
		if("set_link_finish_mode")
			var/datum/erp_link/link = find_own_link(params["ref"])
			return link?.set_finish_mode(params["value"])
		if("set_speed")
			if(!isnum(params["value"]))
				return FALSE
			speed = clamp(round(params["value"]), SEX_SPEED_MIN, SEX_SPEED_MAX)
			return TRUE
		if("set_force")
			if(!isnum(params["value"]))
				return FALSE
			force = clamp(round(params["value"]), SEX_FORCE_MIN, SEX_FORCE_MAX)
			return TRUE
		if("set_finish_mode")
			if(!(params["value"] in list(ERP_FINISH_MANUAL, ERP_FINISH_ACTOR, ERP_FINISH_TARGET)))
				return FALSE
			finish_mode = params["value"]
			return TRUE
		if("set_partner")
			return choose_known_partner(params["ref"])
		if("toggle_favourite")
			var/datum/erp_profile/profile = get_profile()
			return profile?.toggle_favourite(params["id"])
	return FALSE

/datum/erp_panel/proc/choose_known_partner(new_partner_ref)
	if(new_partner_ref == REF(owner))
		set_partner(owner)
		return TRUE
	for(var/datum/weakref/known_ref as anything in known_partners)
		var/mob/living/carbon/human/known = known_ref.resolve()
		if(known && REF(known) == new_partner_ref)
			set_partner(known)
			return TRUE
	return FALSE

/datum/erp_panel/proc/handle_body_act(action, list/params)
	var/datum/erp_profile/profile = get_profile()
	if(!profile)
		return FALSE
	var/datum/erp_body/body = owner.get_erp_body()
	switch(action)
		if("toggle_hidden")
			set_hidden(!hidden)
			return TRUE
		if("toggle_yield")
			return toggle_yield()
		if("toggle_knot")
			use_knot = !use_knot
			return TRUE
		if("toggle_climax_inside")
			body.climax_inside = !body.climax_inside
			return TRUE
		if("toggle_moaning")
			profile.moaning = !profile.moaning
			profile.save()
			return TRUE
		if("toggle_frozen")
			SEND_SIGNAL(owner, COMSIG_SEX_FREEZE_AROUSAL)
			return TRUE
		if("set_arousal")
			return set_arousal(params["value"])
		if("flip")
			return flip()
		if("set_erect_mode")
			return body.set_erect_mode(params["value"])
		if("toggle_spill")
			var/datum/erp_organ/organ = istext(params["id"]) ? GLOB.erp_organs[params["id"]] : null
			if(!organ?.can_be_filled)
				return FALSE
			body.spill[organ.id] = !body.spill[organ.id]
			return TRUE
		if("set_sensitivity")
			if(!profile.set_sensitivity(params["id"], params["value"]))
				return FALSE
			profile.save()
			return TRUE
		if("set_kink")
			if(!profile.set_kink(params["id"], params["value"]))
				return FALSE
			profile.save()
			return TRUE
	return FALSE

/datum/erp_panel/proc/handle_custom_act(action, list/params)
	var/datum/erp_profile/profile = get_profile()
	if(!profile)
		return FALSE
	switch(action)
		if("create_custom")
			if(!profile.create_custom_action(params["fields"]))
				return FALSE
			update_static_data(owner)
			return TRUE
		if("update_custom")
			var/datum/erp_action/custom/custom_action = find_custom_action(profile, params["id"])
			if(!custom_action || !islist(params["fields"]))
				return FALSE
			stop_action(custom_action)
			custom_action.set_fields(params["fields"])
			profile.save()
			update_static_data(owner)
			return TRUE
		if("delete_custom")
			var/datum/erp_action/custom/custom_action = find_custom_action(profile, params["id"])
			if(!custom_action)
				return FALSE
			stop_action(custom_action)
			profile.delete_custom_action(custom_action.custom_id)
			update_static_data(owner)
			return TRUE
	return FALSE

/datum/erp_panel/proc/find_custom_action(datum/erp_profile/profile, action_id)
	return istext(action_id) ? profile.custom_actions[action_id] : null
