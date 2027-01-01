/datum/erp_action/extreme
	abstract_type = /datum/erp_action/extreme
	category = ERP_CATEGORY_EXTREME

/datum/erp_action/extreme/spanking
	name = "Spank them"
	description = "Hurts. Works through clothing."
	actor_organ = ERP_ORGAN_HANDS
	target_organ = ERP_ORGAN_BODY
	target_exposed = FALSE
	check_same_tile = FALSE
	sound = ERP_SOUND_SLAP
	target_arousal = 1
	target_pain = 8
	message_start = "{actor} raises {actor_their} hand over {target}'s backside!"
	message_tick = "{actor} {force} spanks {target}{rough?, leaving a mark:}!"
	message_finish = "{actor} stops spanking {target}."

/datum/erp_action/extreme/tail_spanking
	name = "Spank them with your tail"
	actor_organ = ERP_ORGAN_TAIL
	target_organ = ERP_ORGAN_BODY
	description = "Hurts. Works through clothing."
	target_exposed = FALSE
	check_same_tile = FALSE
	sound = ERP_SOUND_SLAP
	target_arousal = 1
	target_pain = 8
	message_start = "{actor} raises {actor_their} tail over {target}'s backside!"
	message_tick = "{actor} {force} lashes {target}'s backside with {actor_their} tail!"
	message_finish = "{actor} lowers {actor_their} tail."

/datum/erp_action/extreme/trample
	name = "Step on their groin"
	description = "Hurts. Works through clothing."
	actor_organ = ERP_ORGAN_LEGS
	target_organ = ERP_ORGAN_BODY
	actor_exposed = FALSE
	target_exposed = FALSE
	check_same_tile = FALSE
	target_arousal = 1
	target_pain = 8
	message_start = "{actor} sets {actor_their} foot on {target}'s groin!"
	message_tick = "{actor} {force} grinds {actor_their} foot into {target}'s groin."
	message_finish = "{actor} takes {actor_their} foot off {target}."

/datum/erp_action/extreme/deep_throat
	name = "Force yourself down their throat"
	description = "Hurts. Needs a grab, or a partner who yields to you."
	actor_organ = ERP_ORGAN_PENIS
	target_organ = ERP_ORGAN_MOUTH
	require_grab = TRUE
	thrust = TRUE
	sound = ERP_SOUND_MOUTH
	stamina_cost = 1
	intensity = 4
	actor_arousal = 2
	target_pain = 9
	message_start = "{actor} forces {actor_their} pintle down {target}'s throat!"
	message_tick = "{actor} {force} {knot?knot-fucks:fucks} {target}'s throat."
	message_finish = "{actor} pulls {actor_their} pintle out of {target}'s throat."
	message_climax_actor = "{actor} cums down {target}'s throat!"

/datum/erp_action/extreme/force_face
	name = "Force their mouth between your legs"
	description = "Needs a grab, or a partner who yields to you."
	actor_organ = ERP_ORGAN_VAGINA
	target_organ = ERP_ORGAN_MOUTH
	require_grab = TRUE
	thrust = TRUE
	sound = ERP_SOUND_MOUTH
	stamina_cost = 1
	intensity = 4
	actor_arousal = 2
	target_pain = 6
	message_start = "{actor} forces {target}'s face between {actor_their} thighs!"
	message_tick = "{actor} {force} grinds {actor_their} cunt against {target}'s face."
	message_finish = "{actor} lets go of {target}'s head."
	message_climax_actor = "{actor} climaxes against {target}'s face!"

/datum/erp_action/extreme/smother
	name = "Smother them with your breasts"
	description = "Needs a grab, or a partner who yields to you."
	actor_organ = ERP_ORGAN_BREASTS
	target_organ = ERP_ORGAN_MOUTH
	actor_exposed = FALSE
	require_grab = TRUE
	stamina_cost = 1
	actor_arousal = 1
	target_pain = 6
	message_start = "{actor} presses {target}'s face into {actor_their} breasts!"
	message_tick = "{actor} {force} smothers {target} with {actor_their} breasts."
	message_finish = "{actor} lets {target} breathe."

/datum/erp_action/extreme/trample/get_block_reason(datum/erp_context/context, datum/erp_link/current_link)
	if(context.actor.lying)
		return "You must be standing."
	if(!context.target.lying)
		return "[context.target] must be lying down."
	return ..()
