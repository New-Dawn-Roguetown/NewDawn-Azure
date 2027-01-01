/datum/erp_action/touch
	abstract_type = /datum/erp_action/touch
	category = ERP_CATEGORY_TOUCH

/datum/erp_action/touch/caress
	name = "Caress their body"
	description = "Run your hands over them. Works through clothing."
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_BODY
	target_exposed = FALSE
	check_same_tile = FALSE
	target_arousal = 0.5
	message_start = "{actor} places {actor_their} hands on {target}..."
	message_tick = "{actor} {force} caresses {target}'s body."
	message_finish = "{actor} takes {actor_their} hands off {target}."

/datum/erp_action/touch/grind
	name = "Grind against them"
	description = "Press your body to theirs. Works through clothing."
	actor_organ = ERP_ORGAN_BODY
	target_organ = ERP_ORGAN_BODY
	thrust = TRUE
	actor_arousal = 1
	target_arousal = 0.5
	message_start = "{actor} presses {actor_their} body against {target}..."
	message_tick = "{actor} {force} grinds against {target}."
	message_finish = "{actor} pulls away from {target}."

/datum/erp_action/touch/fondle_breasts
	name = "Fondle their breasts"
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_BREASTS
	check_same_tile = FALSE
	target_arousal = 1
	target_pain = 2
	message_start = "{actor} reaches for {target}'s breasts..."
	message_tick = "{actor} {force} fondles {target}'s {big?heavy :}breasts."
	message_finish = "{actor} lets go of {target}'s breasts."
	message_climax_target = "{target} shudders in climax!"

/datum/erp_action/touch/fondle_testicles
	name = "Fondle their testicles"
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_PENIS
	check_same_tile = FALSE
	target_arousal = 1
	target_pain = 2
	message_start = "{actor} cups {target}'s testicles..."
	message_tick = "{actor} {force} fondles {target}'s testicles."
	message_finish = "{actor} lets go of {target}'s testicles."
	message_climax_target = "{target} spills over {actor}'s fingers!"

/datum/erp_action/touch/fondle_testicles/is_visible(mob/living/carbon/human/actor, mob/living/carbon/human/target)
	return ..() && target.getorganslot(ORGAN_SLOT_TESTICLES)

/datum/erp_action/touch/stroke_penis
	name = "Stroke their penis"
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_PENIS
	check_same_tile = FALSE
	sound = ERP_SOUND_WET
	intensity = 3
	target_arousal = 2
	message_start = "{actor} wraps {actor_their} hand around {target}'s pintle..."
	message_tick = "{actor} {force} strokes {target}'s pintle."
	message_finish = "{actor} lets go of {target}'s pintle."
	message_climax_target = "{target} spills over {actor}'s hand!"

/datum/erp_action/touch/stroke_clit
	name = "Stroke their clit"
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_VAGINA
	check_same_tile = FALSE
	sound = ERP_SOUND_WET
	intensity = 3
	target_arousal = 2
	message_start = "{actor} slips {actor_their} fingers between {target}'s thighs..."
	message_tick = "{actor} {force} strokes {target}'s clit."
	message_finish = "{actor} takes {actor_their} fingers away from {target}."
	message_climax_target = "{target} shudders in climax!"

/datum/erp_action/touch/finger_vagina
	name = "Finger their vagina"
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_VAGINA
	check_same_tile = FALSE
	sound = ERP_SOUND_WET
	intensity = 3
	target_arousal = 2
	target_pain = 4
	message_start = "{actor} slides {actor_their} fingers into {target}'s cunt..."
	message_tick = "{actor} {force} fingers {target}'s cunt."
	message_finish = "{actor} slides {actor_their} fingers out of {target}'s cunt."
	message_climax_target = "{target} clenches around {actor}'s fingers in climax!"

/datum/erp_action/touch/finger_anus
	name = "Finger their anus"
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_ANUS
	check_same_tile = FALSE
	sound = ERP_SOUND_WET
	intensity = 3
	target_arousal = 2
	target_pain = 4
	message_start = "{actor} slides {actor_their} fingers into {target}'s ass..."
	message_tick = "{actor} {force} fingers {target}'s ass."
	message_finish = "{actor} slides {actor_their} fingers out of {target}'s ass."
	message_climax_target = "{target} clenches around {actor}'s fingers in climax!"

/datum/erp_action/touch/masturbate_over
	name = "Masturbate over them"
	description = "Stroke yourself and finish on your partner."
	actor_organ = ERP_ORGAN_PENIS
	target_organ = ERP_ORGAN_BODY
	target_exposed = FALSE
	check_same_tile = FALSE
	sound = ERP_SOUND_WET
	actor_arousal = 2
	message_start = "{actor} takes {actor_their} pintle in hand over {target}..."
	message_tick = "{actor} {force} strokes {actor_their} pintle over {target}."
	message_finish = "{actor} stops stroking {actor_their} pintle."
	message_climax_actor = "{actor} spills over {target}'s body!"

/datum/erp_action/touch/self_breasts
	name = "Fondle your breasts"
	scope = ERP_SCOPE_SELF
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_BREASTS
	check_same_tile = FALSE
	masturbation = TRUE
	intensity = 1
	target_arousal = 1
	target_pain = 2
	message_start = "{actor} cups {actor_their} breasts..."
	message_tick = "{actor} {force} fondles {actor_their} breasts."
	message_finish = "{actor} lets go of {actor_their} breasts."
	message_climax_actor = "{actor} shudders in climax!"

/datum/erp_action/touch/self_penis
	name = "Stroke your penis"
	scope = ERP_SCOPE_SELF
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_PENIS
	check_same_tile = FALSE
	masturbation = TRUE
	sound = ERP_SOUND_WET
	intensity = 1
	target_arousal = 2
	message_start = "{actor} takes {actor_their} pintle in hand..."
	message_tick = "{actor} {force} strokes {actor_their} pintle."
	message_finish = "{actor} stops stroking {actor_their} pintle."
	message_climax_actor = "{actor} spills over {actor_their} own hand!"

/datum/erp_action/touch/self_clit
	name = "Stroke your clit"
	scope = ERP_SCOPE_SELF
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_VAGINA
	check_same_tile = FALSE
	masturbation = TRUE
	sound = ERP_SOUND_WET
	intensity = 1
	target_arousal = 2
	message_start = "{actor} slips {actor_their} fingers between {actor_their} thighs..."
	message_tick = "{actor} {force} strokes {actor_their} clit."
	message_finish = "{actor} takes {actor_their} fingers away."
	message_climax_actor = "{actor} shudders in climax!"

/datum/erp_action/touch/self_vagina
	name = "Finger your vagina"
	scope = ERP_SCOPE_SELF
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_VAGINA
	check_same_tile = FALSE
	masturbation = TRUE
	sound = ERP_SOUND_WET
	intensity = 1
	target_arousal = 2
	target_pain = 4
	message_start = "{actor} slides {actor_their} fingers into {actor_their} cunt..."
	message_tick = "{actor} {force} fingers {actor_their} cunt."
	message_finish = "{actor} slides {actor_their} fingers out."
	message_climax_actor = "{actor} shudders in climax!"

/datum/erp_action/touch/self_anus
	name = "Finger your anus"
	scope = ERP_SCOPE_SELF
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_ANUS
	check_same_tile = FALSE
	masturbation = TRUE
	sound = ERP_SOUND_WET
	intensity = 1
	target_arousal = 2
	target_pain = 4
	message_start = "{actor} slides {actor_their} fingers into {actor_their} ass..."
	message_tick = "{actor} {force} fingers {actor_their} ass."
	message_finish = "{actor} slides {actor_their} fingers out."
	message_climax_actor = "{actor} shudders in climax!"
