#define LOADOUT_BLUNT_ARMOR_MULT 0.6
#define LOADOUT_SHARP_ARMOR_MULT 0.5
#define LOADOUT_FORCE_MULT 0.7
#define LOADOUT_WDEFENSE_MULT 0.5
#define LOADOUT_INTEGRITY_VARIANCE 16

/datum/loadout_item
	var/keep_loadout_stats = FALSE

/obj/item
	var/weakened_reproduction = FALSE

/obj/item/proc/apply_loadout_reproduction()
	var/reproduction_note = "This item carries no value, save to its owner."
	desc = desc ? "[desc] [reproduction_note]" : reproduction_note

	if(force > 0 || force_wielded > 0)
		force = round(force * LOADOUT_FORCE_MULT)
		force_wielded = round(force_wielded * LOADOUT_FORCE_MULT)
		weakened_reproduction = TRUE

	if(wdefense > 0)
		wdefense = round(wdefense * LOADOUT_WDEFENSE_MULT)
		weakened_reproduction = TRUE

	update_force_dynamic()
	update_wdefense_dynamic()

/obj/item/clothing/apply_loadout_reproduction()
	. = ..()
	if(!istype(armor))
		return
	if(max(armor.blunt, armor.slash, armor.stab, armor.piercing) <= 0)
		return

	armor = armor.setRating(
		loadout_reduced_rating(armor.blunt, LOADOUT_BLUNT_ARMOR_MULT),
		loadout_reduced_rating(armor.slash, LOADOUT_SHARP_ARMOR_MULT),
		loadout_reduced_rating(armor.stab, LOADOUT_SHARP_ARMOR_MULT),
		loadout_reduced_rating(armor.piercing, LOADOUT_SHARP_ARMOR_MULT),
	)

	var/integrity_cap = ARMOR_INT_CHEST_LIGHT_BASE + rand(-LOADOUT_INTEGRITY_VARIANCE, LOADOUT_INTEGRITY_VARIANCE)
	max_integrity = min(max_integrity, integrity_cap)
	obj_integrity = max_integrity
	weakened_reproduction = TRUE

/obj/item/enchantingkit/pre_attack(obj/item/I, mob/user)
	if(istype(I) && I.weakened_reproduction && is_type_in_list(I, target_items))
		to_chat(user, span_warning("[I] is a mere reproduction. [src] has no effect on it."))
		return TRUE
	return ..()

/proc/loadout_reduced_rating(rating, multiplier)
	if(rating <= 0)
		return rating
	return max(1, round(rating * multiplier))

#undef LOADOUT_BLUNT_ARMOR_MULT
#undef LOADOUT_SHARP_ARMOR_MULT
#undef LOADOUT_FORCE_MULT
#undef LOADOUT_WDEFENSE_MULT
#undef LOADOUT_INTEGRITY_VARIANCE
