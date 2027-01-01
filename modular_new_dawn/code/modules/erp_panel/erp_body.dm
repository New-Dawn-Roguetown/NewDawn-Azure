/mob/living/carbon/human
	var/defiant = TRUE
	var/datum/erp_body/erp_body
	var/datum/erp_panel/erp_panel
	var/datum/weakref/erp_yielding_to

/mob/living/carbon/human/Destroy()
	QDEL_NULL(erp_panel)
	QDEL_NULL(erp_body)
	erp_yielding_to = null
	return ..()

/mob/living/carbon/human/proc/get_erp_body()
	RETURN_TYPE(/datum/erp_body)
	if(!erp_body)
		erp_body = new(src)
	return erp_body

/mob/living/carbon/human/proc/is_yielding_to(mob/living/carbon/human/partner)
	return partner && erp_yielding_to?.resolve() == partner

/datum/erp_body
	var/mob/living/carbon/human/owner
	var/list/soreness = list()
	var/list/fullness = list()
	var/list/spill = list()
	var/erect_mode = ERP_ERECT_AUTO
	var/climax_inside = TRUE
	var/last_recovery = 0

/datum/erp_body/New(mob/living/carbon/human/new_owner)
	. = ..()
	owner = new_owner
	last_recovery = world.time

/datum/erp_body/Destroy()
	owner = null
	return ..()

/datum/erp_body/proc/recover()
	var/elapsed = (world.time - last_recovery) / (1 SECONDS)
	if(elapsed < 1)
		return
	last_recovery = world.time
	for(var/organ_id in soreness)
		soreness[organ_id] = max(soreness[organ_id] - elapsed * 0.2, 0)
	for(var/organ_id in fullness)
		fullness[organ_id] = max(fullness[organ_id] - elapsed * 0.1, 0)

/datum/erp_body/proc/get_soreness(organ_id)
	recover()
	return soreness[organ_id] || 0

/datum/erp_body/proc/add_soreness(organ_id, amount)
	soreness[organ_id] = min(get_soreness(organ_id) + amount, ERP_MAX_SORENESS)

/datum/erp_body/proc/get_fullness(organ_id)
	recover()
	return fullness[organ_id] || 0

/datum/erp_body/proc/add_fullness(organ_id, amount)
	var/new_fullness = get_fullness(organ_id) + amount
	fullness[organ_id] = min(new_fullness, ERP_MAX_FULLNESS)
	if(new_fullness > ERP_MAX_FULLNESS && spill[organ_id])
		new /obj/effect/decal/cleanable/coom(get_turf(owner))

/datum/erp_body/proc/set_erect_mode(new_mode)
	var/static/list/states = list(
		ERP_ERECT_AUTO = null,
		ERP_ERECT_NONE = ERECT_STATE_NONE,
		ERP_ERECT_PARTIAL = ERECT_STATE_PARTIAL,
		ERP_ERECT_HARD = ERECT_STATE_HARD,
	)
	if(!(new_mode in states))
		return FALSE
	var/obj/item/organ/penis/penis = owner.getorganslot(ORGAN_SLOT_PENIS)
	if(!penis)
		return FALSE
	erect_mode = new_mode
	penis.manual_erect_state = states[new_mode]
	penis.on_arousal_changed()
	return TRUE
