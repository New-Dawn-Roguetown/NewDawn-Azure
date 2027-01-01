#define ERP_START_COOLDOWN (0.5 SECONDS)
#define ERP_FLIP_COOLDOWN (1 SECONDS)

/datum/erp_panel
	var/mob/living/carbon/human/owner
	var/datum/weakref/partner_ref
	var/list/datum/weakref/known_partners = list()
	var/speed = SEX_SPEED_MID
	var/force = SEX_FORCE_MID
	var/finish_mode = ERP_FINISH_ACTOR
	var/hidden = FALSE
	var/use_knot = FALSE
	COOLDOWN_DECLARE(start_cooldown)
	COOLDOWN_DECLARE(flip_cooldown)

/datum/erp_panel/New(mob/living/carbon/human/new_owner)
	. = ..()
	owner = new_owner
	partner_ref = WEAKREF(owner)

/datum/erp_panel/Destroy()
	SStgui.close_uis(src)
	for(var/datum/erp_link/link as anything in get_own_links())
		qdel(link)
	owner = null
	partner_ref = null
	known_partners = null
	return ..()

/mob/living/carbon/human/proc/open_erp_panel(mob/living/carbon/human/target)
	var/reason = get_erp_block_reason(src, target)
	if(reason)
		to_chat(src, span_warning("[reason]"))
		return FALSE
	if(!erp_panel)
		erp_panel = new(src)
	erp_panel.set_partner(target)
	erp_panel.ui_interact(src)
	return TRUE

/datum/erp_panel/proc/get_profile()
	return owner.client?.prefs?.get_erp_profile()

/datum/erp_panel/proc/get_partner()
	return partner_ref?.resolve() || owner

/datum/erp_panel/proc/set_partner(mob/living/carbon/human/new_partner)
	partner_ref = WEAKREF(new_partner)
	if(new_partner == owner)
		return
	known_partners -= partner_ref
	known_partners.Insert(1, partner_ref)
	if(length(known_partners) > ERP_MAX_PARTNERS)
		known_partners.Cut(ERP_MAX_PARTNERS + 1)

/datum/erp_panel/proc/get_own_links()
	. = list()
	for(var/datum/erp_link/link as anything in GLOB.erp_links)
		if(link.actor == owner)
			. += link

/datum/erp_panel/proc/count_links()
	return length(get_own_links())

/datum/erp_panel/proc/find_link(link_ref)
	for(var/datum/erp_link/link as anything in get_erp_links_of(owner))
		if(REF(link) == link_ref)
			return link
	return null

/datum/erp_panel/proc/find_own_link(link_ref)
	var/datum/erp_link/link = find_link(link_ref)
	return link?.actor == owner ? link : null

/datum/erp_panel/proc/get_start_block_reason(datum/erp_action/action, mob/living/carbon/human/partner)
	if(!action)
		return "That action does not exist."
	var/reason = get_erp_block_reason(owner, partner)
	if(reason)
		return reason
	return action.get_block_reason(new /datum/erp_context(owner, partner))

/datum/erp_panel/proc/start_action(action_id)
	if(!COOLDOWN_FINISHED(src, start_cooldown))
		return FALSE
	COOLDOWN_START(src, start_cooldown, ERP_START_COOLDOWN)
	var/datum/erp_profile/profile = get_profile()
	var/datum/erp_action/action = profile?.get_action(action_id)
	var/mob/living/carbon/human/partner = get_partner()
	var/reason = get_start_block_reason(action, partner)
	if(reason)
		to_chat(owner, span_warning("[reason]"))
		return FALSE
	var/datum/erp_link/link = new(src, action, partner)
	link.start()
	return TRUE

/datum/erp_panel/proc/stop_all()
	for(var/datum/erp_link/link as anything in get_own_links())
		link.stop()

/datum/erp_panel/proc/stop_action(datum/erp_action/action)
	for(var/datum/erp_link/link as anything in get_own_links())
		if(link.action == action)
			link.stop()

/datum/erp_panel/proc/set_hidden(new_hidden)
	hidden = !!new_hidden
	for(var/datum/erp_link/link as anything in get_own_links())
		link.hidden = hidden

/datum/erp_panel/proc/toggle_yield()
	var/mob/living/carbon/human/partner = get_partner()
	if(partner == owner)
		return FALSE
	if(owner.is_yielding_to(partner))
		owner.erp_yielding_to = null
	else
		owner.erp_yielding_to = WEAKREF(partner)
	return TRUE

/datum/erp_panel/proc/flip()
	if(!COOLDOWN_FINISHED(src, flip_cooldown) || !owner.lying)
		return FALSE
	COOLDOWN_START(src, flip_cooldown, ERP_FLIP_COOLDOWN)
	owner.lying = owner.lying == 270 ? 90 : 270
	owner.update_transform()
	owner.lying_prev = owner.lying
	return TRUE

/datum/erp_panel/proc/set_arousal(percent)
	if(!isnum(percent))
		return FALSE
	SEND_SIGNAL(owner, COMSIG_SEX_SET_AROUSAL, clamp(round(percent), 0, 100) / 100 * ACTIVE_EJAC_THRESHOLD)
	owner.apply_status_effect(/datum/status_effect/debuff/no_coom_cheating)
	return TRUE

#undef ERP_START_COOLDOWN
#undef ERP_FLIP_COOLDOWN
