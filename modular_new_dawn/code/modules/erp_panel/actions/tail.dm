/datum/erp_action/tail
	abstract_type = /datum/erp_action/tail
	category = ERP_CATEGORY_TAIL
	actor_organ = ERP_ORGAN_TAIL
	check_same_tile = FALSE

/datum/erp_action/tail/rub
	name = "Rub them with your tail"
	target_organ = ERP_ORGAN_BODY
	target_exposed = FALSE
	target_arousal = 0.5
	message_start = "{actor} presses {actor_their} tail against {target}..."
	message_tick = "{actor} {force} rubs {actor_their} tail against {target}."
	message_finish = "{actor} draws {actor_their} tail away from {target}."

/datum/erp_action/tail/breasts
	name = "Squeeze their breasts with your tail"
	target_organ = ERP_ORGAN_BREASTS
	target_arousal = 1
	target_pain = 2
	message_start = "{actor} coils {actor_their} tail around {target}'s breasts..."
	message_tick = "{actor} {force} squeezes {target}'s {big?heavy :}breasts with {actor_their} tail."
	message_finish = "{actor} uncoils {actor_their} tail from {target}'s breasts."
	message_climax_target = "{target} shudders in climax!"

/datum/erp_action/tail/penis
	name = "Stroke their penis with your tail"
	target_organ = ERP_ORGAN_PENIS
	intensity = 3
	sound = ERP_SOUND_WET
	target_arousal = 3
	target_pain = 7
	message_start = "{actor} coils {actor_their} tail around {target}'s pintle..."
	message_tick = "{actor} {force} strokes {target}'s pintle with {actor_their} tail."
	message_finish = "{actor} uncoils {actor_their} tail from {target}'s pintle."
	message_climax_target = "{target} spills over {actor}'s tail!"

/datum/erp_action/tail/vaginal
	name = "Tail in their vagina"
	target_organ = ERP_ORGAN_VAGINA
	intensity = 3
	sound = ERP_SOUND_WET
	target_arousal = 3
	target_pain = 4
	message_start = "{actor} slides {actor_their} tail into {target}'s cunt..."
	message_tick = "{actor} {force} works {actor_their} tail in {target}'s cunt."
	message_finish = "{actor} pulls {actor_their} tail out of {target}'s cunt."
	message_climax_target = "{target} clenches around {actor}'s tail in climax!"

/datum/erp_action/tail/anal
	name = "Tail in their anus"
	target_organ = ERP_ORGAN_ANUS
	intensity = 3
	sound = ERP_SOUND_WET
	target_arousal = 2.4
	target_pain = 7
	message_start = "{actor} slides {actor_their} tail into {target}'s ass..."
	message_tick = "{actor} {force} works {actor_their} tail in {target}'s ass."
	message_finish = "{actor} pulls {actor_their} tail out of {target}'s ass."
	message_climax_target = "{target} clenches around {actor}'s tail in climax!"

/datum/erp_action/tail/oral
	name = "Tail in their mouth"
	target_organ = ERP_ORGAN_MOUTH
	intensity = 3
	sound = ERP_SOUND_MOUTH
	target_arousal = 3
	target_pain = 7
	message_start = "{actor} slides {actor_their} tail into {target}'s mouth..."
	message_tick = "{actor} {force} works {actor_their} tail in {target}'s mouth."
	message_finish = "{actor} pulls {actor_their} tail out of {target}'s mouth."

/datum/erp_action/tail/pet
	name = "Stroke their tail"
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_TAIL
	target_arousal = 0.5
	message_start = "{actor} lays {actor_their} hands on {target}'s tail..."
	message_tick = "{actor} {force} strokes {target}'s tail."
	message_finish = "{actor} lets go of {target}'s tail."

/datum/erp_action/tail/take_vaginal
	name = "Take their tail vaginally"
	actor_organ = ERP_ORGAN_VAGINA
	target_organ = ERP_ORGAN_TAIL
	intensity = 3
	sound = ERP_SOUND_WET
	actor_arousal = 3
	actor_pain = 4
	message_start = "{actor} guides {target}'s tail into {actor_their} cunt..."
	message_tick = "{actor} {force} moves on {target}'s tail."
	message_finish = "{actor} slips off {target}'s tail."
	message_climax_actor = "{actor} clenches around {target}'s tail in climax!"

/datum/erp_action/tail/take_anal
	name = "Take their tail anally"
	actor_organ = ERP_ORGAN_ANUS
	target_organ = ERP_ORGAN_TAIL
	intensity = 3
	sound = ERP_SOUND_WET
	actor_arousal = 2.4
	actor_pain = 7
	message_start = "{actor} guides {target}'s tail into {actor_their} ass..."
	message_tick = "{actor} {force} moves on {target}'s tail."
	message_finish = "{actor} slips off {target}'s tail."
	message_climax_actor = "{actor} clenches around {target}'s tail in climax!"

/datum/erp_action/tail/self_pet
	name = "Stroke your tail"
	scope = ERP_SCOPE_SELF
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_TAIL
	masturbation = TRUE
	intensity = 1
	target_arousal = 0.5
	message_start = "{actor} lays {actor_their} hands on {actor_their} tail..."
	message_tick = "{actor} {force} strokes {actor_their} tail."
	message_finish = "{actor} lets go of {actor_their} tail."

/datum/erp_action/tail/self_breasts
	name = "Squeeze your breasts with your tail"
	scope = ERP_SCOPE_SELF
	target_organ = ERP_ORGAN_BREASTS
	masturbation = TRUE
	intensity = 1
	target_arousal = 1
	target_pain = 2
	message_start = "{actor} coils {actor_their} tail around {actor_their} breasts..."
	message_tick = "{actor} {force} squeezes {actor_their} breasts with {actor_their} tail."
	message_finish = "{actor} uncoils {actor_their} tail from {actor_their} breasts."
	message_climax_actor = "{actor} shudders in climax!"

/datum/erp_action/tail/self_penis
	name = "Stroke your penis with your tail"
	scope = ERP_SCOPE_SELF
	target_organ = ERP_ORGAN_PENIS
	masturbation = TRUE
	intensity = 1
	sound = ERP_SOUND_WET
	target_arousal = 2
	message_start = "{actor} coils {actor_their} tail around {actor_their} pintle..."
	message_tick = "{actor} {force} strokes {actor_their} pintle with {actor_their} tail."
	message_finish = "{actor} uncoils {actor_their} tail from {actor_their} pintle."
	message_climax_actor = "{actor} spills over {actor_their} own tail!"

/datum/erp_action/tail/self_vaginal
	name = "Tail in your vagina"
	scope = ERP_SCOPE_SELF
	target_organ = ERP_ORGAN_VAGINA
	masturbation = TRUE
	intensity = 1
	sound = ERP_SOUND_WET
	target_arousal = 2
	target_pain = 4
	message_start = "{actor} slides {actor_their} tail into {actor_their} cunt..."
	message_tick = "{actor} {force} works {actor_their} tail in {actor_their} cunt."
	message_finish = "{actor} pulls {actor_their} tail out of {actor_their} cunt."
	message_climax_actor = "{actor} shudders in climax!"

/datum/erp_action/tail/self_anal
	name = "Tail in your anus"
	scope = ERP_SCOPE_SELF
	target_organ = ERP_ORGAN_ANUS
	masturbation = TRUE
	intensity = 1
	sound = ERP_SOUND_WET
	target_arousal = 2
	target_pain = 4
	message_start = "{actor} slides {actor_their} tail into {actor_their} ass..."
	message_tick = "{actor} {force} works {actor_their} tail in {actor_their} ass."
	message_finish = "{actor} pulls {actor_their} tail out of {actor_their} ass."
	message_climax_actor = "{actor} shudders in climax!"

/datum/erp_action/tail/self_oral
	name = "Suck your tail"
	scope = ERP_SCOPE_SELF
	target_organ = ERP_ORGAN_MOUTH
	masturbation = TRUE
	intensity = 1
	sound = ERP_SOUND_MOUTH
	target_arousal = 0.5
	message_start = "{actor} brings {actor_their} tail to {actor_their} mouth..."
	message_tick = "{actor} {force} sucks {actor_their} tail."
	message_finish = "{actor} takes {actor_their} tail out of {actor_their} mouth."
