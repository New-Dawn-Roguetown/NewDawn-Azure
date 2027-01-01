/datum/erp_action/oral
	abstract_type = /datum/erp_action/oral
	category = ERP_CATEGORY_ORAL
	sound = ERP_SOUND_MOUTH

/datum/erp_action/oral/kiss
	name = "Kiss them"
	actor_organ = ERP_ORGAN_MOUTH
	target_organ = ERP_ORGAN_MOUTH
	check_same_tile = FALSE
	actor_arousal = 1
	target_arousal = 1
	actor_pain = 2
	target_pain = 2
	message_start = "{actor} leans in to kiss {target}..."
	message_tick = "{actor} {force} kisses {target}."
	message_finish = "{actor} breaks the kiss with {target}."

/datum/erp_action/oral/suck_nipples
	name = "Suck their nipples"
	actor_organ = ERP_ORGAN_MOUTH
	target_organ = ERP_ORGAN_BREASTS
	check_same_tile = FALSE
	target_arousal = 1
	target_pain = 3
	message_start = "{actor} lowers {actor_their} mouth to {target}'s breasts..."
	message_tick = "{actor} {force} sucks {target}'s nipples."
	message_finish = "{actor} lifts {actor_their} mouth from {target}'s breasts."
	message_climax_target = "{target} shudders in climax!"

/datum/erp_action/oral/fellatio
	name = "Suck their penis"
	actor_organ = ERP_ORGAN_MOUTH
	target_organ = ERP_ORGAN_PENIS
	check_same_tile = FALSE
	intensity = 4
	target_arousal = 2
	message_start = "{actor} takes {target}'s pintle into {actor_their} mouth..."
	message_tick = "{actor} {force} sucks {target}'s pintle."
	message_finish = "{actor} lets {target}'s pintle out of {actor_their} mouth."
	message_climax_target = "{target} cums into {actor}'s mouth!"

/datum/erp_action/oral/cunnilingus
	name = "Lick their vagina"
	actor_organ = ERP_ORGAN_MOUTH
	target_organ = ERP_ORGAN_VAGINA
	intensity = 4
	target_arousal = 2
	target_pain = 3
	message_start = "{actor} buries {actor_their} face between {target}'s thighs..."
	message_tick = "{actor} {force} licks {target}'s cunt."
	message_finish = "{actor} lifts {actor_their} face from between {target}'s thighs."
	message_climax_target = "{target} climaxes against {actor}'s mouth!"

/datum/erp_action/oral/anilingus
	name = "Lick their anus"
	actor_organ = ERP_ORGAN_MOUTH
	target_organ = ERP_ORGAN_ANUS
	intensity = 3
	target_arousal = 2
	message_start = "{actor} spreads {target}'s buttocks and leans in..."
	message_tick = "{actor} {force} licks {target}'s ass."
	message_finish = "{actor} pulls {actor_their} face away from {target}'s ass."
	message_climax_target = "{target} shudders in climax!"

/datum/erp_action/oral/face_sitting
	name = "Sit on their face"
	actor_organ = ERP_ORGAN_VAGINA
	target_organ = ERP_ORGAN_MOUTH
	intensity = 3
	actor_arousal = 2
	actor_pain = 3
	message_start = "{actor} lowers {actor_their} cunt onto {target}'s face..."
	message_tick = "{actor} {force} rocks {actor_their} cunt against {target}'s mouth."
	message_finish = "{actor} gets off {target}'s face."
	message_climax_actor = "{actor} climaxes against {target}'s mouth!"
