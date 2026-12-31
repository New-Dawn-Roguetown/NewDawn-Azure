#define AP_NONE		0
#define AP_LIGHT	30
#define AP_MEDIUM	55
#define AP_HEAVY	75
#define AP_BSTEEL	100

#define AP_TO_PEN_TIER(ap) (((ap) >= AP_LIGHT) + ((ap) >= AP_MEDIUM) + ((ap) >= AP_HEAVY) + ((ap) >= AP_BSTEEL))
#define STAT_MOD(stat) floor(((stat) - 10) / 2)
#define ARMOR_DEGRADATION_CLASS(clothing) ((clothing).armor_class == ARMOR_CLASS_NONE ? (clothing).integ_armor_mod : (clothing).armor_class)
#define NORMALIZE_ARMOR_TYPE(d_type) (GLOB.armor_type_by_bclass[d_type] || (d_type))
#define CANONICAL_INTEGRITY_ZONE(def_zone) GLOB.canonical_integrity_zones[def_zone]

// Armor integrity degradation multipliers - blunt damage
#define ARMOR_DEGR_BLUNT_LIGHT 0.5
#define ARMOR_DEGR_BLUNT_MEDIUM 0.75
#define ARMOR_DEGR_BLUNT_HEAVY 1.5

// Armor integrity degradation multipliers - cutting damage
#define ARMOR_DEGR_CUT_LIGHT 1.25
#define ARMOR_DEGR_CUT_MEDIUM 0.75
#define ARMOR_DEGR_CUT_HEAVY 0.5

// Armor integrity degradation multipliers - piercing damage
#define ARMOR_DEGR_PIERCE_LIGHT 0.75
#define ARMOR_DEGR_PIERCE_MEDIUM 1.0
#define ARMOR_DEGR_PIERCE_HEAVY 0.75

#define ARMOR_BLOCK_THRESHOLD_RATIO 0.5
#define SKIN_ARMOR_BLOCK_THRESHOLD_RATIO 0.25

#define ACC_RANGED_FARSIGHT_SKILL_REDUCTION 1.5
#define ACC_RANGED_FARSIGHT_MIN 1

#undef RANGED_PER_DAMAGE_BASELINE
#undef RANGED_PER_DAMAGE_SOFTCAP
#undef RANGED_PER_DAMAGE_MULT
#undef RANGED_PER_DAMAGE_CAPPEDMULT
#undef RANGED_PER_DAMAGE_FLOOR

#define BCLASS_FROST		"frost"
#define BCLASS_ELECTRICAL	"electrical"
#define BCLASS_ACID			"acid"

#undef STRONG_STANCE_DMG_BONUS
#undef WEAK_STANCE_DMG_MULT
#undef STRONG_SHP_BONUS
#define STRONG_SHP_BONUS 1
#undef STRONG_INTG_BONUS
#define STRONG_INTG_BONUS 2

#define BLUNT_DEFAULT_PENFACTOR		1
#define STR_PEN_FACTOR			2
#define PER_PEN_FACTOR		2
#define INTENT_BASE_AP			10

#define INTENT_PEN_NONE				0
#define INTENT_PEN_TRACE			0.25
#define INTENT_PEN_GLANCING			0.5
#define INTENT_PEN_BASIC			1
#define INTENT_PEN_BASIC_PLUS		1.25
#define INTENT_PEN_SOLID			1.5
#define INTENT_PEN_KEEN				1.75
#define INTENT_PEN_STRONG			2
#define INTENT_PEN_STRONG_PLUS		2.25
#define INTENT_PEN_PIERCING			2.5
#define INTENT_PEN_PIERCING_PLUS	2.85
#define INTENT_PEN_PUNCTURE			3
#define INTENT_PEN_PUNCTURE_PLUS	3.75
#define INTENT_PEN_ARMOR_BREAKER	4

#define BLUNT_AP_MOD_LIGHT -10
#define BLUNT_AP_MOD_MEDIUM -6
#define BLUNT_AP_MOD_HEAVY 26

#define BLUNT_VITAL_CHEST_HEAVY 6
#define BLUNT_VITAL_CHEST_MEDIUM 5
#define BLUNT_VITAL_CHEST_LIGHT 4
#define BLUNT_VITAL_HEAD_HEAVY 6
#define BLUNT_VITAL_HEAD_MEDIUM 5
#define BLUNT_VITAL_HEAD_LIGHT 4

#define FATIGUE_SKILL_REDUCTION_PER_RANK 0.05

#define BATTERED_CAP_RATIO 0.5
#define BATTERED_DECAY_DELAY (4 SECONDS)
#define BATTERED_DECAY_PER_SECOND 6
#define BATTERED_BLOCK_RATIO 0.05
#define BATTERED_BLOCK_MAX 5
#define BATTERED_HEART_MAX 40
#define BATTERED_STOMACH_MISSING 30

/// Damage variance range, in percent, for bows, crossbows and slings.
#define RANGED_VARIANCE_RANGE 20
/// Variance percentile at or below which a hit announces as weak.
#define VARIANCE_LOW_PERCENTILE 10
/// Variance percentile at or above which a hit announces as strong.
#define VARIANCE_HIGH_PERCENTILE 90
#define SPELL_VARIANCE_LOW 15
#define SPELL_VARIANCE_MID 25
#define SPELL_VARIANCE_HIGH 40

#undef SHARPNESS_ONHIT_DECAY
#define SHARPNESS_ONHIT_DECAY		1	//Sharpness decay on parry.

#undef UNARMED_DAMAGE_DEFAULT
#define UNARMED_DAMAGE_DEFAULT		12
#undef UNARMED_DAMAGE_CIVILBARB

#undef TEMPO_CULL_DELAY
#undef TEMPO_DELAY_ONE
#undef TEMPO_DELAY_TWO
#undef TEMPO_DELAY_MAX
#undef TEMPO_CAP
#undef TEMPO_MAX
#undef TEMPO_TWO
#undef TEMPO_ONE
#undef TEMPO_TAG_STAMLOSS_PARRY
#undef TEMPO_TAG_STAMLOSS_DODGE
#undef TEMPO_TAG_ARMOR_INTEGFACTOR
#undef TEMPO_TAG_NOLOS_PARRY
#undef TEMPO_TAG_NOLOS_DODGE
#undef TEMPO_TAG_DEF_SHARPNESSFACTOR
#undef TEMPO_TAG_DEF_INTEGFACTOR
#undef TEMPO_TAG_PARRYCD_BONUS
#undef TEMPO_TAG_RCLICK_CD_BONUS
#undef TEMPO_TAG_FEINTBAIT_FOV
#undef TEMPO_TAG_DEF_BONUS
#undef TEMPO_TAG_DODGE_LOSS
#undef TEMPO_DODGE_LOSS_NORMAL
#undef TEMPO_DODGE_LOSS_LESS
#undef TEMPO_DODGE_LOSS_NONE
#undef TEMPO_TAG_BINDABLE
#undef TEMPO_TAG_EQUIPTOSS
#undef TEMPO_FACTION_KEEP
#undef TEMPO_FACTION_WRETCH
#undef TEMPO_FACTION_CHURCH

#undef CONSTITUTION_BLEEDRATE_MOD
#define CONSTITUTION_BLEEDRATE_MOD 0.025	//How much slower we'll be bleeding for every CON point. 0.1 = 10% slower.
#define FEMORAL_ARTERY_BLEEDRATE 35
/// Bleed curve exponent while conscious.
#define CONSCIOUS_BLEED_PRESSURE_EXPONENT 0.3
/// Internal bleed curve exponent while conscious.
#define CONSCIOUS_INTERNAL_BLEED_PRESSURE_EXPONENT 0.8
/// External bleed fraction in shock.
#define SHOCK_BLEED_FRACTION 0.02
/// Internal bleed fraction in shock.
#define SHOCK_INTERNAL_BLEED_FRACTION 0.015
/// Flat shock blood loss per tick.
#define SHOCK_BLEED_FLAT 1.45
/// Delay before a pierced heart crashes blood pressure.
#define HEART_BP_CRASH_DELAY (10 SECONDS)
/// Time before frostbite drops a limb.
#define FROSTBITE_LOOSE_WARNING (3 MINUTES)
/// Impact damage per tile of knockback left.
#define SMASH_IMPACT_DAMAGE_PER_TILE 5
/// Most knockback tiles that count toward impact damage.
#define SMASH_IMPACT_MAX_TILES 6
/// Infection chance added by a filthy weapon, an animal attacker or a bite.
#define INFECTION_FILTHY_BONUS 5
/// Infection chance added by a deadite attacker.
#define INFECTION_DEADITE_BONUS 5
/// Infection chance added by standing in sewer, swamp or bloody water.
#define INFECTION_FOUL_WATER_BONUS 3
/// Infection chance removed per point of CON above 10, and added per point below.
#define INFECTION_CON_PER_POINT 1
#define INFECTION_STAGE_INFECTED 1
#define INFECTION_STAGE_FESTERING 2
#define INFECTION_STAGE_NECROTIC 3
#define INFECTION_STAGE_SKELETAL 4
#define TRAIT_BONE_CURSED "bone_cursed"
#define INFECTION_FIRST_STAGE_TIME_MULT 1.5
#define INFECTION_LATER_STAGE_TIME_MULT 2
#define INFECTION_CLEAN_BASE_CHANCE 70
#define INFECTION_CLEAN_PER_SKILL 10
#define FESTERING_ALCOHOL_BASE_CHANCE 20
#define FESTERING_ALCOHOL_PER_SKILL 15
/// A gap between living infection ticks longer than this pauses the infection's clock for the gap.
#define INFECTION_CLOCK_PAUSE_GAP (10 SECONDS)
/// Shortest time, before the CON modifier, for a fresh infection to fester, and for a corpse's flesh to become infected.
#define INFECTION_FESTER_MIN_TIME (10 MINUTES)
/// Longest time, before the CON modifier, for a fresh infection to fester, and for a corpse's flesh to become infected.
#define INFECTION_FESTER_MAX_TIME (20 MINUTES)
#define INFECTION_THROB_CHANCE 2
#define INFECTION_THROB_PAIN 100
#define INFECTION_THROB_MIN_TIME (3 SECONDS)
#define INFECTION_THROB_MAX_TIME (6 SECONDS)
#define BANDAGE_INFECTION_DC 15
#define BANDAGE_RANCID_TIME (5 MINUTES)
#define BANDAGE_SOAK_TICK_CAP (10 SECONDS)
/// The corpse rot processor ticks every 30 seconds, so only a longer gap pauses a corpse's infection clocks.
#define CORPSE_ROT_CLOCK_GAP (75 SECONDS)
/// Time an NPC corpse stays bare bone before it crumbles to dust.
#define CORPSE_DUST_DELAY (8 MINUTES)
#define ZOMBIE_RISE_MIN_TIME (5 MINUTES)
#define ZOMBIE_RISE_MAX_TIME (10 MINUTES)
#define ZOMBIE_EARLY_ROT_SPEED 2
#define ZOMBIE_FESTERING_ROT_SPEED 4
/// Time between pain emotes from punching heavy armor bare-handed.
#define PUNCH_RECOIL_PAIN_COOLDOWN (5 SECONDS)
/// Oxygen damage per tick from a nicked heart.
#define HEART_PENETRATION_OXYLOSS 5.25
/// Amount of organ damage that counts as a nicked heart.
#define HEART_PENETRATION_NICK_DAMAGE 40
/// How sharply heart oxygen damage grows with organ damage.
#define HEART_PENETRATION_OXYLOSS_EXPONENT 2.2

#undef STANDING_DECAP_GRACE_PERIOD
#undef CRIT_ARMOUR_THRESHOLD
#undef CRIT_RESISTANCE_STACKS_PLAYER
#undef CRIT_RESISTANCE_STACKS_NPC
#undef CRIT_RESISTANCE_STACKS_OP
#undef CRIT_RESISTANCE_EFFECTIVE_BLEEDRATE
#undef CRIT_RESISTANCE_TIMER_CD

// #define HUGBOX

#ifndef HUGBOX
	/// Crit chance multiplier on an undamaged limb.
	#define CRIT_CURVE_FRESH_MULT		0.03
	/// Limb damage fraction at which crits reach full chance.
	#define CRIT_CURVE_FULL_FRACTION	0.75
	/// Shape of the ramp between fresh (undamaged) and full crit chance (75%+ damage).
	#define CRIT_CURVE_EXPONENT			2
	/// A single hit dealing at least this plus the target's CON ignores the curve.
	#define CRIT_CURVE_OVERKILL			90
	/// Flat multiplier on every crit chance.
	#define CRIT_CHANCE_GLOBAL_MULT		0.75
	#define CRIT_SPELL_MULT				0.5
	/// Organ penetration chance multiplier for projectiles.
	#define CRIT_PROJECTILE_ORGAN_MULT	0.5
	/// Crit chance multiplier for crushing hits on a skeleton's bone.
	#define CRIT_SKELETAL_CRUSH_MULT			1.75
#endif

#ifdef HUGBOX
	#define CRIT_LIMB_DISLOCATION_DIVISOR		0.5
	#define CRIT_LIMB_DISLOCATION_THRESHOLD		CRIT_OVERKILL_THRESHOLD_EASY
	#define CRIT_LIMB_FRACTURE_DIVISOR			0.6
	#define CRIT_LIMB_FRACTURE_THRESHOLD		CRIT_OVERKILL_THRESHOLD_NORMAL

	#define CRIT_GROIN_FRACTURE_DIVISOR			0.7
	#define CRIT_GROIN_FRACTURE_THRESHOLD		CRIT_OVERKILL_THRESHOLD_NORMAL

	#define CRIT_CHEST_FRACTURE_DIVISOR			0.6
	#define CRIT_CHEST_FRACTURE_THRESHOLD		CRIT_OVERKILL_THRESHOLD_NORMAL
	#define CRIT_CBT_DIVISOR					0.3
	#define CRIT_CBT_THRESHOLD					CRIT_OVERKILL_THRESHOLD_EASY

	#define CRIT_ARTERY_DIVISOR					0.5
	#define CRIT_ARTERY_THRESHOLD				CRIT_OVERKILL_THRESHOLD_EASY
	#define CRIT_ARTERY_CHEST_DIVISOR			0.6
	#define CRIT_ARTERY_CHEST_THRESHOLD			CRIT_OVERKILL_THRESHOLD_NORMAL
	#define CRIT_DISEMBOWEL_DIVISOR				0.6
	#define CRIT_DISEMBOWEL_THRESHOLD			CRIT_OVERKILL_THRESHOLD_HARD
	#define CRIT_SCARRING_DIVISOR				0.4
	#define CRIT_SCARRING_THRESHOLD				CRIT_OVERKILL_THRESHOLD_EASY

	#define CRIT_BURN_DIVISOR					0.5
	#define CRIT_BURN_THRESHOLD					CRIT_OVERKILL_THRESHOLD_HARD

	#define CRIT_NECK_DISLOCATION_DIVISOR		1.0
	#define CRIT_NECK_DISLOCATION_THRESHOLD		CRIT_OVERKILL_THRESHOLD_HARD
	#define CRIT_NECK_FRACTURE_DIVISOR			1.0
	#define CRIT_NECK_FRACTURE_THRESHOLD		CRIT_OVERKILL_THRESHOLD_HARD
	#define CRIT_HEAD_FRACTURE_DIVISOR			0.65
	#define CRIT_HEAD_FRACTURE_THRESHOLD		CRIT_OVERKILL_THRESHOLD_NORMAL
	#define CRIT_SKULL_FRACTURE_DIVISOR			0.7
	#define CRIT_SKULL_FRACTURE_THRESHOLD		CRIT_OVERKILL_THRESHOLD_HARD
	#define CRIT_FACE_FRACTURE_DIVISOR			0.4
	#define CRIT_FACE_FRACTURE_THRESHOLD		CRIT_OVERKILL_THRESHOLD_EASY
	#define CRIT_MOUTH_FRACTURE_DIVISOR			0.3
	#define CRIT_MOUTH_FRACTURE_THRESHOLD		CRIT_OVERKILL_THRESHOLD_EASY

	#define CRIT_ARTERY_NECK_DIVISOR			0.6
	#define CRIT_ARTERY_NECK_THRESHOLD			CRIT_OVERKILL_THRESHOLD_NORMAL
	#define CRIT_FACIAL_STAB_DIVISOR			0.4
	#define CRIT_FACIAL_STAB_THRESHOLD			CRIT_OVERKILL_THRESHOLD_EASY

	#define CRIT_CHEST_ORGAN_STAB_DIVISOR		0.7
	#define CRIT_CHEST_ORGAN_STAB_THRESHOLD		CRIT_OVERKILL_THRESHOLD_NORMAL
	#define CRIT_CHEST_ORGAN_SLASH_DIVISOR		0.8
	#define CRIT_CHEST_ORGAN_SLASH_THRESHOLD	CRIT_OVERKILL_THRESHOLD_HARD
	#define CRIT_CHEST_ORGAN_BLUNT_DIVISOR		0.75
	#define CRIT_CHEST_ORGAN_BLUNT_THRESHOLD	CRIT_OVERKILL_THRESHOLD_VERY_HARD

	#define CRIT_BRAIN_PENETRATION_DIVISOR		0.8
	#define CRIT_BRAIN_PENETRATION_THRESHOLD	CRIT_OVERKILL_THRESHOLD_VERY_HARD
	#define CRIT_BRAIN_BLUNT_DIVISOR			0.8
	#define CRIT_BRAIN_BLUNT_THRESHOLD			CRIT_OVERKILL_THRESHOLD_NORMAL

	// Overkill threshold base values
	#define CRIT_OVERKILL_THRESHOLD_EASY		85
	#define CRIT_OVERKILL_THRESHOLD_NORMAL		90
	#define CRIT_OVERKILL_THRESHOLD_HARD		95
	#define CRIT_OVERKILL_THRESHOLD_VERY_HARD	100
#else
	#define CRIT_LIMB_DISLOCATION_DIVISOR		0
	#define CRIT_LIMB_DISLOCATION_THRESHOLD		0
	#define CRIT_LIMB_FRACTURE_DIVISOR			0
	#define CRIT_LIMB_FRACTURE_THRESHOLD		0

	#define CRIT_GROIN_FRACTURE_DIVISOR			0
	#define CRIT_GROIN_FRACTURE_THRESHOLD		0

	#define CRIT_CHEST_FRACTURE_DIVISOR			0
	#define CRIT_CHEST_FRACTURE_THRESHOLD		0
	#define CRIT_CBT_DIVISOR					0
	#define CRIT_CBT_THRESHOLD					0

	#define CRIT_ARTERY_DIVISOR					0
	#define CRIT_ARTERY_THRESHOLD				0
	#define CRIT_ARTERY_CHEST_DIVISOR			0
	#define CRIT_ARTERY_CHEST_THRESHOLD			0
	#define CRIT_DISEMBOWEL_DIVISOR				0
	#define CRIT_DISEMBOWEL_THRESHOLD			0
	#define CRIT_SCARRING_DIVISOR				0
	#define CRIT_SCARRING_THRESHOLD				0

	#define CRIT_BURN_DIVISOR					0
	#define CRIT_BURN_THRESHOLD					0

	#define CRIT_NECK_DISLOCATION_DIVISOR		0
	#define CRIT_NECK_DISLOCATION_THRESHOLD		0
	#define CRIT_NECK_FRACTURE_DIVISOR			0
	#define CRIT_NECK_FRACTURE_THRESHOLD		0
	#define CRIT_HEAD_FRACTURE_DIVISOR			0
	#define CRIT_HEAD_FRACTURE_THRESHOLD		0
	#define CRIT_SKULL_FRACTURE_DIVISOR			0
	#define CRIT_SKULL_FRACTURE_THRESHOLD		0
	#define CRIT_FACE_FRACTURE_DIVISOR			0
	#define CRIT_FACE_FRACTURE_THRESHOLD		0
	#define CRIT_MOUTH_FRACTURE_DIVISOR			0
	#define CRIT_MOUTH_FRACTURE_THRESHOLD		0

	#define CRIT_ARTERY_NECK_DIVISOR			0
	#define CRIT_ARTERY_NECK_THRESHOLD			0
	#define CRIT_FACIAL_STAB_DIVISOR			0
	#define CRIT_FACIAL_STAB_THRESHOLD			0

	#define CRIT_CHEST_ORGAN_STAB_DIVISOR		0
	#define CRIT_CHEST_ORGAN_STAB_THRESHOLD		0
	#define CRIT_CHEST_ORGAN_SLASH_DIVISOR		0
	#define CRIT_CHEST_ORGAN_SLASH_THRESHOLD	0
	#define CRIT_CHEST_ORGAN_BLUNT_DIVISOR		0
	#define CRIT_CHEST_ORGAN_BLUNT_THRESHOLD	0

	#define CRIT_BRAIN_PENETRATION_DIVISOR		0
	#define CRIT_BRAIN_PENETRATION_THRESHOLD	0
	#define CRIT_BRAIN_BLUNT_DIVISOR			0
	#define CRIT_BRAIN_BLUNT_THRESHOLD			0

	#define CRIT_OVERKILL_THRESHOLD_EASY		0
	#define CRIT_OVERKILL_THRESHOLD_NORMAL		0
	#define CRIT_OVERKILL_THRESHOLD_HARD		0
	#define CRIT_OVERKILL_THRESHOLD_VERY_HARD	0
#endif

/// From /obj/item/organ/proc/Insert() (mob/living/carbon/receiver, obj/item/organ/inserted, special)
#define COMSIG_MOB_ORGAN_INSERTED "mob_organ_inserted"

#define SURGERY_CONSTRUCT (1<<8)

#define PARRY_DISARM 2

#define CHOKE_OXY_RECOVERY_PER_TICK 1.25

#undef BRAIN_DAMAGE_DEATH
#define BRAIN_DAMAGE_DEATH 100

#define GIANT_WEAPON			(1<<17) // Weapon designed for giants - requires double STR for non-giants

#define span_electrical(str) ("<span class='electrical'>" + (str) + "</span>")
#define span_bone_grey(str) ("<span class='bone_grey'>" + (str) + "</span>")
#define span_infection_purple(str) ("<span class='infection_purple'>" + (str) + "</span>")
#define span_frostbite(str) ("<span class='frostbite'>" + (str) + "</span>")
#define span_charred(str) ("<span class='charred'>" + (str) + "</span>")
#define span_acid(str) ("<span class='acid'>" + (str) + "</span>")

#define TRAIT_GIANT_WEAPON_WIELDER "Giant Weapon Wielder" // Allows use of giant weapons without doubling minstr
#define TRAIT_FILTHY_WEAPON "filthy_weapon"
#define TRAIT_BP_CRASH "bp_crash" // Blood pressure has crashed.

#define STATIC_DEFENSE_ROLL 10

#define OXY_TAPER_PRECRIT_MIN 0.5
#define OXY_TAPER_CRIT_MULT 0.2
#define OXY_TAPER_DEATH_MULT 0.05

#define WEAKPOINT_BASE_NECK 40
#define WEAKPOINT_BASE_EYE 25
#define WEAKPOINT_SKILL_FLOOR 2
#define WEAKPOINT_SKILL_SPAN 4
#define WEAKPOINT_FINESSE_FLOOR 0.1
#define WEAKPOINT_FINESSE_SPAN 10
#define WEAKPOINT_FINESSE_CAP 1.5
#define WEAKPOINT_GUARD_PER_SKILL 0.15
#define WEAKPOINT_GUARD_PER_SPD 0.05
#define WEAKPOINT_GUARD_MIN 0.1
#define WEAKPOINT_UNWIELDY_MULT 0.5
#define WEAKPOINT_CLINCH_DAGGER_MULT 3
#define WEAKPOINT_CLINCH_HALFSWORD_MULT 2
#define WEAKPOINT_CLINCH_LONG_MULT 0.5
#define WEAKPOINT_TARGET_DOWN_MULT 2.5
#define WEAKPOINT_UNBALANCED_MULT 1.5
#define WEAKPOINT_REACH_MULT 0.25

#define UNARMED_BARE_PARRY_PENALTY 4
#define EXPERT_PARRY_BONUS 6
#define POINT_BLANK_PARRY_DC 20
#define OPEN_FRACTURE_CHANCE 25
#define NPC_UNARMED_OBSTACLE_MULT 2
#define NPC_INTENT_ARMOR_BLOCKED_RATING 50
#define BB_OBSTACLE_BASH_TARGET "bb_obstacle_bash_target"
#define BB_OBSTACLE_BASH_UNTIL "bb_obstacle_bash_until"
#define OBSTACLE_BASH_TARGET_MEMORY (5 SECONDS)
#define SWIFT_PARRY_SPEED_SCALE 0.375

#define WRESTLE_CMODE_BONUS 3
#define WRESTLE_RESTRAINED_BONUS 3
#define WRESTLE_STANCE_BONUS 1
#define WRESTLE_STRONG_STAMINA_MULT 1.5

#define TACKLE_KNOCKDOWN (2 SECONDS)
#define TACKLE_FAIL_STAMINA 20
#define TACKLE_BONUS_BEHIND 5
#define TACKLE_BONUS_SIDE 1
#define TACKLE_BONUS_FRONT_READY -8

#define WRESTLE_BIG_TARGET_PENALTY 5
#define WRESTLE_CLEAR_MARGIN 5

#define RESIST_UPGRADED_PENALTY 2
#define RESIST_TWO_HANDS_PENALTY 1
#define RESIST_CHOKEHOLD_PENALTY 1
#define RESIST_INTERCEPT_BONUS 2
#define RESIST_PACIFIST_NEEDED_ROLL 16
#define RESIST_REGRAB_COOLDOWN (2 SECONDS)

#define DISARM_WEAK_GRAB_PENALTY 2
#define DISARM_UPGRADED_BONUS 1
#define DISARM_WIELDED_PENALTY 2

#define THROW_STAMINA 15
#define THROW_KNOCKDOWN (2 SECONDS)
#define THROW_UPGRADED_BONUS 2

#define TAKEDOWN_TIME (1.5 SECONDS)
#define TAKEDOWN_STAMINA 12
#define TAKEDOWN_FAIL_STAMINA 5
#define TAKEDOWN_ACTION_DELAY (1 SECONDS)
#define TAKEDOWN_TWO_HANDS_BONUS 2
#define TAKEDOWN_UPGRADED_BONUS 2

#define STAND_UP_TWO_HANDS_PENALTY 2

#define CHOKE_STAMINA 7
#define CHOKE_BEHIND_MULT 1.2
#define CHOKE_GROUND_MULT 1.5

#define JOINT_LOCK_INTERVAL (2 SECONDS)
#define JOINT_LOCK_STAMINA 4
#define JOINT_LOCK_BATTERED 5
#define JOINT_LOCK_PAIN_RATIO 0.1
#define JOINT_LOCK_MAX_PAIN_STEPS 5

#define DISLOCATE_STAMINA 10
#define DISLOCATE_QUICK_PENALTY 2
#define DISLOCATE_LOCKED_BONUS 3
#define DISLOCATE_LOCKED_TIME (4 SECONDS)
#define DISLOCATE_TOUGH_PENALTY 4
#define DISLOCATE_DAMAGE 8

#define STATUS_TIP_BLEEDING "Blood leaks freely from my open wound! I need a bandage, a hot iron or a needle and thread to stop it. I can slow it with a firm grip."
#define STATUS_TIP_CURSED "Something foul from a beast's bite has taken root in my blood. I fear what I am becoming."
#define STATUS_TIP_NECROSIS "The flesh here is dead and black. A surgeon could excise the rot. If I'm lucky, a priest of Pestra or an Intervention can cure it."
#define STATUS_TIP_NECROSIS_VITAL "The flesh here is dead and black. The rot poisons my blood. Only a priest of Pestra or an Intervention can cure it."
#define STATUS_TIP_NECROSIS_UNDEAD "Dead flesh on a dead body. The rot is no threat to one such as me."
#define STATUS_TIP_SKELETON "Nothing is left but bone. Perhaps a skilled surgeon or a miracle can restore it."
#define STATUS_TIP_SKELETON_UNDEAD "Bare bone, as befits a thing like me. It serves me as well as flesh ever did."
#define STATUS_TIP_CRIPPLED "This limb will not obey me. Whatever ails it must be treated before it will work again."
#define STATUS_TIP_STEMMED "Pressure on the wound is slowing the bleeding."
