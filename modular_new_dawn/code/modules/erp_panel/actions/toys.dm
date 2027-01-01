/datum/erp_action/toys
	abstract_type = /datum/erp_action/toys
	category = ERP_CATEGORY_TOYS
	needs_toy = TRUE
	sound = ERP_SOUND_SLAP
	stamina_cost = 1

/datum/erp_action/toys/vaginal
	name = "Toy in their vagina"
	description = "Needs a dildo in your active hand."
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_VAGINA
	intensity = 4
	target_arousal = 2
	message_start = "{actor} slides a dildo into {target}'s cunt!"
	message_tick = "{actor} {force} works a dildo in {target}'s cunt."
	message_finish = "{actor} pulls the dildo out of {target}'s cunt."
	message_climax_target = "{target} clenches around the dildo in climax!"

/datum/erp_action/toys/anal
	name = "Toy in their anus"
	description = "Needs a dildo in your active hand."
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_ANUS
	intensity = 4
	target_arousal = 2
	message_start = "{actor} slides a dildo into {target}'s ass!"
	message_tick = "{actor} {force} works a dildo in {target}'s ass."
	message_finish = "{actor} pulls the dildo out of {target}'s ass."
	message_climax_target = "{target} clenches around the dildo in climax!"

/datum/erp_action/toys/oral
	name = "Toy in their mouth"
	description = "Needs a dildo in your active hand."
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_MOUTH
	sound = ERP_SOUND_MOUTH
	target_arousal = 0.5
	message_start = "{actor} slides a dildo into {target}'s mouth!"
	message_tick = "{actor} {force} works a dildo in {target}'s mouth."
	message_finish = "{actor} pulls the dildo out of {target}'s mouth."

/datum/erp_action/toys/self_vaginal
	name = "Toy in your vagina"
	description = "Needs a dildo in your active hand."
	scope = ERP_SCOPE_SELF
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_VAGINA
	check_same_tile = FALSE
	masturbation = TRUE
	intensity = 1
	target_arousal = 2
	message_start = "{actor} slides a dildo into {actor_their} cunt!"
	message_tick = "{actor} {force} works a dildo in {actor_their} cunt."
	message_finish = "{actor} pulls the dildo out of {actor_their} cunt."
	message_climax_actor = "{actor} shudders in climax!"

/datum/erp_action/toys/self_anal
	name = "Toy in your anus"
	description = "Needs a dildo in your active hand."
	scope = ERP_SCOPE_SELF
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_ANUS
	check_same_tile = FALSE
	masturbation = TRUE
	intensity = 1
	target_arousal = 2
	message_start = "{actor} slides a dildo into {actor_their} ass!"
	message_tick = "{actor} {force} works a dildo in {actor_their} ass."
	message_finish = "{actor} pulls the dildo out of {actor_their} ass."
	message_climax_actor = "{actor} shudders in climax!"

/datum/erp_action/toys/self_oral
	name = "Toy in your mouth"
	description = "Needs a dildo in your active hand."
	scope = ERP_SCOPE_SELF
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_MOUTH
	check_same_tile = FALSE
	masturbation = TRUE
	sound = ERP_SOUND_MOUTH
	intensity = 1
	target_arousal = 0.5
	message_start = "{actor} takes a dildo into {actor_their} mouth..."
	message_tick = "{actor} {force} sucks the dildo."
	message_finish = "{actor} takes the dildo out of {actor_their} mouth."
