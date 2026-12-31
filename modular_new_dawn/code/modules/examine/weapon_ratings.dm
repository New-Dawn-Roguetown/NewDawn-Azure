/proc/rating_color(tier, max_tier)
	var/static/list/scale = list("#8f8979", "#b4a88a", "#cdbb8e", "#d9b473", "#e0a958", "#dd7c48", "#e2604f")
	var/position = 1 + round((tier - 1) * (length(scale) - 1) / (max_tier - 1))
	return scale[position]

/proc/rating_text(word, tier, max_tier, hint)
	return SPAN_TOOLTIP(hint, "<font color='[rating_color(tier, max_tier)]'>[word]</font>")

/proc/get_force_tier(force)
	if(force < 10)
		return 1
	if(force < 15)
		return 2
	if(force < 20)
		return 3
	if(force < 25)
		return 4
	if(force < 30)
		return 5
	if(force <= 35)
		return 6
	return FORCE_RATING_TIERS

/obj/item/proc/force_rating_text(force)
	return rating_text(get_force_string(round(force)), get_force_tier(force), FORCE_RATING_TIERS, "Exact force: [force]")

/obj/item/proc/get_force_change_text(old_force, new_force)
	var/old_word = get_force_string(round(old_force))
	var/new_word = get_force_string(round(new_force))
	if(old_word != new_word)
		return "[old_word] -> [new_word]"
	if(new_force > old_force)
		return "[old_word], slightly stronger"
	return "[old_word], slightly weaker"

/proc/get_damfactor_tier(damfactor)
	if(damfactor < 0.75)
		return 1
	if(damfactor < 1)
		return 2
	if(damfactor == 1)
		return 3
	if(damfactor < 1.2)
		return 4
	if(damfactor < 1.5)
		return 5
	return DAMFACTOR_RATING_TIERS

/proc/get_damfactor_string(damfactor)
	var/static/list/words = list("Feeble", "Light", "Even", "Firm", "Heavy", "Brutal")
	return words[get_damfactor_tier(damfactor)]

/proc/get_damfactor_hint(damfactor)
	return "Weapon force is multiplied by [round(damfactor, 0.01)]"

/proc/damfactor_rating_text(damfactor)
	return rating_text(get_damfactor_string(damfactor), get_damfactor_tier(damfactor), DAMFACTOR_RATING_TIERS, get_damfactor_hint(damfactor))

/proc/get_penetration_string(tier)
	var/static/list/words = list("Glancing", "Keen", "Strong", "Piercing", "Armor-breaking")
	return words[tier]

/proc/get_intent_penetration_tier(penfactor)
	if(penfactor < INTENT_PEN_BASIC)
		return 1
	if(penfactor < INTENT_PEN_STRONG)
		return 2
	if(penfactor < INTENT_PEN_PUNCTURE)
		return 3
	if(penfactor < INTENT_PEN_ARMOR_BREAKER)
		return 4
	return PENETRATION_RATING_TIERS

/proc/get_intent_penetration_hint(penfactor)
	return "Lowers the armor rating by [round(penfactor * INTENT_BASE_AP)], plus [round(penfactor, 0.01)] for each point of the stat bonus"

/proc/intent_penetration_text(d_type, penfactor)
	var/tier = get_intent_penetration_tier(penfactor)
	return "[capitalize(d_type)], " + rating_text(get_penetration_string(tier), tier, PENETRATION_RATING_TIERS, get_intent_penetration_hint(penfactor))

/proc/get_projectile_penetration_tier(armor_penetration)
	return AP_TO_PEN_TIER(armor_penetration) + 1

/proc/projectile_penetration_text(d_type, armor_penetration)
	var/tier = get_projectile_penetration_tier(armor_penetration)
	return "[capitalize(d_type)], " + rating_text(get_penetration_string(tier), tier, PENETRATION_RATING_TIERS, "Lowers the armor rating by [armor_penetration]")
