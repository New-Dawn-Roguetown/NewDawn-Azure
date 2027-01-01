/datum/erp_action/intercourse
	abstract_type = /datum/erp_action/intercourse
	category = ERP_CATEGORY_INTERCOURSE

/datum/erp_action/intercourse/vaginal
	name = "Vaginal sex"
	description = "Enter your partner."
	actor_organ = ERP_ORGAN_PENIS
	target_organ = ERP_ORGAN_VAGINA
	thrust = TRUE
	sound = ERP_SOUND_SLAP
	stamina_cost = 1
	intensity = 4
	actor_arousal = 2
	target_arousal = 2.4
	target_pain = 9
	message_start = "{actor} slides {actor_their} pintle into {target}'s cunt!"
	message_tick = "{actor} {force} {knot?knot-fucks:fucks} {target}'s cunt."
	message_finish = "{actor} pulls {actor_their} pintle out of {target}'s cunt."
	message_climax_actor = "{actor} cums into {target}'s cunt!"
	message_climax_target = "{target} clenches around {actor}'s pintle in climax!"

/datum/erp_action/intercourse/anal
	name = "Anal sex"
	description = "Enter your partner from behind."
	actor_organ = ERP_ORGAN_PENIS
	target_organ = ERP_ORGAN_ANUS
	thrust = TRUE
	sound = ERP_SOUND_SLAP
	stamina_cost = 1
	intensity = 4
	actor_arousal = 2
	target_arousal = 2.4
	target_pain = 9
	message_start = "{actor} slides {actor_their} pintle into {target}'s ass!"
	message_tick = "{actor} {force} {knot?knot-fucks:fucks} {target}'s ass."
	message_finish = "{actor} pulls {actor_their} pintle out of {target}'s ass."
	message_climax_actor = "{actor} cums into {target}'s ass!"
	message_climax_target = "{target} clenches around {actor}'s pintle in climax!"

/datum/erp_action/intercourse/ride_vaginal
	name = "Ride them vaginally"
	description = "Take your partner inside while you lead."
	actor_organ = ERP_ORGAN_VAGINA
	target_organ = ERP_ORGAN_PENIS
	thrust = TRUE
	sound = ERP_SOUND_SLAP
	stamina_cost = 1
	intensity = 4
	actor_arousal = 2
	target_arousal = 2.4
	actor_pain = 4
	message_start = "{actor} gets on top of {target} and takes {target_their} pintle into {actor_their} cunt!"
	message_tick = "{actor} {force} rides {target}."
	message_finish = "{actor} gets off {target}."
	message_climax_actor = "{actor} clenches around {target}'s pintle in climax!"
	message_climax_target = "{target} cums into {actor}'s cunt!"

/datum/erp_action/intercourse/ride_anal
	name = "Ride them anally"
	description = "Take your partner inside while you lead."
	actor_organ = ERP_ORGAN_ANUS
	target_organ = ERP_ORGAN_PENIS
	thrust = TRUE
	sound = ERP_SOUND_SLAP
	stamina_cost = 1
	intensity = 4
	actor_arousal = 2
	target_arousal = 2.4
	actor_pain = 4
	message_start = "{actor} gets on top of {target} and takes {target_their} pintle into {actor_their} ass!"
	message_tick = "{actor} {force} rides {target}."
	message_finish = "{actor} gets off {target}."
	message_climax_actor = "{actor} clenches around {target}'s pintle in climax!"
	message_climax_target = "{target} cums into {actor}'s ass!"

/datum/erp_action/intercourse/oral
	name = "Use their mouth"
	description = "Move while your partner takes you orally."
	actor_organ = ERP_ORGAN_PENIS
	target_organ = ERP_ORGAN_MOUTH
	thrust = TRUE
	sound = ERP_SOUND_MOUTH
	stamina_cost = 1
	intensity = 3
	actor_arousal = 2
	target_pain = 3
	message_start = "{actor} slides {actor_their} pintle into {target}'s mouth!"
	message_tick = "{actor} {force} moves in {target}'s mouth."
	message_finish = "{actor} pulls {actor_their} pintle out of {target}'s mouth."
	message_climax_actor = "{actor} cums into {target}'s mouth!"

/datum/erp_action/intercourse/breasts
	name = "Use their breasts"
	actor_organ = ERP_ORGAN_PENIS
	target_organ = ERP_ORGAN_BREASTS
	thrust = TRUE
	sound = ERP_SOUND_WET
	stamina_cost = 1
	intensity = 3
	actor_arousal = 2
	message_start = "{actor} slides {actor_their} pintle between {target}'s breasts!"
	message_tick = "{actor} {force} thrusts between {target}'s {big?heavy :}breasts."
	message_finish = "{actor} pulls back from {target}'s breasts."
	message_climax_actor = "{actor} spills over {target}'s breasts!"

/datum/erp_action/intercourse/give_breasts
	name = "Please them with your breasts"
	actor_organ = ERP_ORGAN_BREASTS
	target_organ = ERP_ORGAN_PENIS
	sound = ERP_SOUND_WET
	stamina_cost = 1
	intensity = 3
	target_arousal = 2
	message_start = "{actor} presses {actor_their} breasts around {target}'s pintle..."
	message_tick = "{actor} {force} works {actor_their} breasts along {target}'s pintle."
	message_finish = "{actor} lets {target}'s pintle slip from between {actor_their} breasts."
	message_climax_target = "{target} spills over {actor}'s breasts!"

/datum/erp_action/intercourse/thighs
	name = "Use their thighs"
	actor_organ = ERP_ORGAN_PENIS
	target_organ = ERP_ORGAN_LEGS
	thrust = TRUE
	sound = ERP_SOUND_SLAP
	stamina_cost = 1
	intensity = 3
	actor_arousal = 2
	message_start = "{actor} slides {actor_their} pintle between {target}'s thighs!"
	message_tick = "{actor} {force} thrusts between {target}'s thighs."
	message_finish = "{actor} pulls back from {target}'s thighs."
	message_climax_actor = "{actor} spills over {target}'s thighs!"

/datum/erp_action/intercourse/give_thighs
	name = "Please them with your thighs"
	actor_organ = ERP_ORGAN_LEGS
	target_organ = ERP_ORGAN_PENIS
	sound = ERP_SOUND_WET
	stamina_cost = 1
	intensity = 3
	target_arousal = 2
	message_start = "{actor} squeezes {target}'s pintle between {actor_their} thighs..."
	message_tick = "{actor} {force} works {actor_their} thighs along {target}'s pintle."
	message_finish = "{actor} lets {target}'s pintle slip from between {actor_their} thighs."
	message_climax_target = "{target} spills over {actor}'s thighs!"

/datum/erp_action/intercourse/buttocks
	name = "Rub against their buttocks"
	description = "Move between the buttocks without entering."
	actor_organ = ERP_ORGAN_PENIS
	target_organ = ERP_ORGAN_BODY
	thrust = TRUE
	sound = ERP_SOUND_SLAP
	stamina_cost = 1
	intensity = 3
	actor_arousal = 2
	message_start = "{actor} presses {actor_their} pintle between {target}'s buttocks!"
	message_tick = "{actor} {force} rubs {actor_their} pintle between {target}'s buttocks."
	message_finish = "{actor} pulls back from {target}'s buttocks."
	message_climax_actor = "{actor} spills over {target}'s back!"

/datum/erp_action/intercourse/frotting
	name = "Rub penises together"
	actor_organ = ERP_ORGAN_PENIS
	target_organ = ERP_ORGAN_PENIS
	thrust = TRUE
	sound = ERP_SOUND_WET
	intensity = 3
	actor_arousal = 1
	target_arousal = 1
	actor_pain = 4
	target_pain = 4
	message_start = "{actor} presses {actor_their} pintle against {target}'s own!"
	message_tick = "{actor} {force} rubs {actor_their} pintle against {target}'s."
	message_finish = "{actor} pulls away from {target}."
	message_climax_actor = "{actor} spills over {target}!"
	message_climax_target = "{target} spills over {actor}!"

/datum/erp_action/intercourse/tribbing
	name = "Rub vulvas together"
	actor_organ = ERP_ORGAN_VAGINA
	target_organ = ERP_ORGAN_VAGINA
	thrust = TRUE
	sound = ERP_SOUND_WET
	stamina_cost = 1
	intensity = 4
	actor_arousal = 1
	target_arousal = 1
	actor_pain = 4
	target_pain = 4
	message_start = "{actor} aligns {actor_their} cunt against {target}'s own!"
	message_tick = "{actor} {force} rubs {actor_their} cunt against {target}'s."
	message_finish = "{actor} pulls away from {target}."
	message_climax_actor = "{actor} shudders in climax!"
	message_climax_target = "{target} shudders in climax!"
