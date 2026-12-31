#define TAT_TRAIT_SKILL_CAP_BONUS_RULES list( \
	TRAIT_SMITHING_EXPERT = list(/datum/skill/craft/weaponsmithing = 6, /datum/skill/craft/armorsmithing = 6, /datum/skill/craft/blacksmithing = 6, /datum/skill/craft/smelting = 6, /datum/skill/craft/engineering = 6, /datum/skill/labor/mining = 6, /datum/skill/craft/masonry = 6, /datum/skill/craft/ceramics = 6), \
	TAT_TRAIT_SKILLED_FORGEHAND = list(/datum/skill/craft/blacksmithing = 5, /datum/skill/craft/smelting = 5, /datum/skill/craft/engineering = 5, /datum/skill/craft/masonry = 5), \
	TAT_TRAIT_SKILLED_ARMORER = list(/datum/skill/craft/armorsmithing = 5, /datum/skill/craft/engineering = 5), \
	TAT_TRAIT_SKILLED_WEAPONSMITH = list(/datum/skill/craft/weaponsmithing = 5, /datum/skill/craft/engineering = 5), \
	TAT_TRAIT_SKILLED_ARTISAN = list(/datum/skill/craft/crafting = 5, /datum/skill/craft/ceramics = 5), \
	TAT_TRAIT_SKILLED_WOODSMAN = list(/datum/skill/labor/lumberjacking = 5, /datum/skill/craft/carpentry = 5), \
	TAT_TRAIT_MASTER_CRAFTSMAN = list(/datum/skill/craft/crafting = 5, /datum/skill/craft/carpentry = 5, /datum/skill/craft/traps = 5), \
	TAT_TRAIT_SKILLED_MASON = list(/datum/skill/craft/masonry = 5, /datum/skill/craft/carpentry = 5, /datum/skill/craft/ceramics = 5), \
	TRAIT_ALCHEMY_EXPERT = list(/datum/skill/craft/alchemy = 6), \
	TAT_TRAIT_SKILLED_ALCHEMIST = list(/datum/skill/craft/alchemy = 5), \
	TRAIT_MEDICINE_EXPERT = list(/datum/skill/misc/medicine = 6), \
	TAT_TRAIT_SKILLED_PHYSICKER = list(/datum/skill/misc/medicine = 5), \
	TRAIT_HOMESTEAD_EXPERT = list(/datum/skill/labor/farming = 6, /datum/skill/labor/mining = 6, /datum/skill/craft/cooking = 6, /datum/skill/labor/fishing = 6, /datum/skill/labor/butchering = 6, /datum/skill/labor/lumberjacking = 6, /datum/skill/craft/masonry = 6, /datum/skill/craft/ceramics = 6, /datum/skill/craft/sewing = 3, /datum/skill/craft/tanning = 3), \
	TAT_TRAIT_SKILLED_COOK = list(/datum/skill/labor/farming = 5, /datum/skill/craft/cooking = 5, /datum/skill/labor/fishing = 5), \
	TRAIT_SURVIVAL_EXPERT = list(/datum/skill/craft/cooking = 6, /datum/skill/labor/fishing = 6, /datum/skill/labor/butchering = 6, /datum/skill/craft/tanning = 6, /datum/skill/craft/sewing = 3), \
	TAT_TRAIT_SKILLED_SURVIVALIST = list(/datum/skill/labor/butchering = 5, /datum/skill/craft/traps = 5, /datum/skill/craft/tanning = 5), \
	TRAIT_SEWING_EXPERT = list(/datum/skill/craft/sewing = 6, /datum/skill/craft/tanning = 6, /datum/skill/labor/butchering = 6), \
	TAT_TRAIT_SKILLED_CLOTHIER = list(/datum/skill/craft/sewing = 5, /datum/skill/craft/tanning = 5), \
	TRAIT_SEEDKNOW = list(/datum/skill/labor/farming = 5), \
	TAT_TRAIT_CAUTIOUS_FISHER = list(/datum/skill/labor/fishing = 5), \
	TRAIT_SQUIRE_REPAIR = list(/datum/skill/craft/armorsmithing = 5, /datum/skill/craft/weaponsmithing = 5), \
	TRAIT_SELF_SUSTENANCE = list(/datum/skill/craft/crafting = 3, /datum/skill/craft/weaponsmithing = 3, /datum/skill/craft/armorsmithing = 3, /datum/skill/craft/blacksmithing = 3, /datum/skill/craft/smelting = 3, /datum/skill/craft/carpentry = 3, /datum/skill/craft/masonry = 3, /datum/skill/craft/traps = 3, /datum/skill/craft/engineering = 3, /datum/skill/craft/cooking = 3, /datum/skill/craft/sewing = 3, /datum/skill/craft/tanning = 3, /datum/skill/craft/ceramics = 3, /datum/skill/craft/alchemy = 3, /datum/skill/labor/farming = 3, /datum/skill/labor/mining = 3, /datum/skill/labor/fishing = 3, /datum/skill/labor/butchering = 3, /datum/skill/labor/lumberjacking = 3), \
	TRAIT_MASTERFUL_HUNTER = list(/datum/skill/misc/hunting = 6, /datum/skill/misc/tracking = 6, /datum/skill/labor/butchering = 6), \
	TRAIT_EXPERT_HUNTER = list(/datum/skill/misc/hunting = 5, /datum/skill/misc/tracking = 5), \
	TAT_TRAIT_HUNTER_SHOOTER = list(/datum/skill/combat/bows = 4, /datum/skill/combat/crossbows = 4, /datum/skill/combat/slings = 4), \
	TAT_TRAIT_SADDLEBORN = list(/datum/skill/misc/riding = 5) \
)

GLOBAL_LIST_INIT(tat_trait_skill_cap_bonus_rules, TAT_TRAIT_SKILL_CAP_BONUS_RULES)

#define TAT_VIRTUE_CHOICE_TRAIT_RULES list( \
	/datum/virtue/utility/skilled = list( \
		TAT_VIRTUE_CHOICE_SKILLED_BSMITH = list(TRAIT_SMITHING_EXPERT), \
		TAT_VIRTUE_CHOICE_SKILLED_TAILOR = list(TRAIT_SEWING_EXPERT), \
		TAT_VIRTUE_CHOICE_SKILLED_HUNTER = list(TRAIT_SURVIVAL_EXPERT, TRAIT_MASTERFUL_HUNTER), \
		TAT_VIRTUE_CHOICE_SKILLED_PHYS = list(TRAIT_MEDICINE_EXPERT, TRAIT_ALCHEMY_EXPERT), \
		TAT_VIRTUE_CHOICE_SKILLED_COOK = list(TRAIT_HOMESTEAD_EXPERT, TRAIT_CICERONE, TRAIT_SEEDKNOW), \
		TAT_VIRTUE_CHOICE_SKILLED_ARTIF = list(TRAIT_SMITHING_EXPERT) \
	), \
	/datum/virtue/utility/apprentice = list( \
		TAT_VIRTUE_CHOICE_APPRENTICE_MINING = list(TRAIT_SMITHING_EXPERT) \
	) \
)

GLOBAL_LIST_INIT(tat_virtue_choice_trait_rules, TAT_VIRTUE_CHOICE_TRAIT_RULES)

#define TAT_BUILD_STAT_BONUS_ADVENTURER 3
#define TAT_BUILD_STAT_BONUS_WANTED 5
#define TAT_BUILD_STAT_BONUS_EXTRA_STATS 3
#define TAT_BUILD_ITEM_BONUS_WANTED 10
#define TAT_BUILD_ITEM_BONUS_LOOTRAT 10
#define TAT_BUILD_ITEM_BONUS_LOOTRAT_2 15

#define TAT_NEGATIVE_DIRECTION_POINT_CAP 4
#define TAT_AVAILABLE_TRAITS_LIST \
	TAT_TRAIT_SPELLBLADE = TAT_TRAIT_ENTRY("Spellblade", 2, "Grants weapon-binding spells, +2 Arcyne Armament, and +3 Arcana. Arcana can be raised to Master."), \
	TAT_TRAIT_SPELLFIST = TAT_TRAIT_ENTRY("Spellfist", 2, "Grants unarmed arcyne combat spells and arcyne momentum."), \
	TAT_TRAIT_EXPERT_ARMAMENT = TAT_TRAIT_ENTRY("Expert Armament", 2, "Raises the Arcyne Armament cap to Expert level once Arcyne Training or Mage Initiate is taken."), \
	TAT_TRAIT_TRADER_LICENSE = TAT_TRAIT_ENTRY("Merchant's Writ", 1, "Unlocks sealed trader caches in the TAT item list."), \
	TAT_TRAIT_BARDIC_INSPIRATION_T1 = TAT_TRAIT_ENTRY("Bardic Inspiration I", 1, "Gain tier 1 bardic inspiration, audience management verbs, and a songbook."), \
	TAT_TRAIT_BARDIC_INSPIRATION_T2 = TAT_TRAIT_ENTRY("Bardic Inspiration II", 2, "Upgrades bardic inspiration to tier 2, increasing audience size and songs known."), \
	TAT_TRAIT_PARTY_LEADER = TAT_TRAIT_ENTRY("Party Leader", 2, "Improves the core Fellowship: nearby fellows gain +1 CON; while at least one fellow is nearby, the leader gains +1 CON, +1 WIL, and +0.5 Fortune per nearby fellow."), \
	TAT_TRAIT_BONUS_STAT_POOL = TAT_TRAIT_ENTRY("Natural Potential", 2, "Grants +3 stat points."), \
	TAT_TRAIT_MENTOR = TAT_TRAIT_ENTRY("Mentor", 0, "Grants +10 loot points and +2 direction points."), \
	TAT_TRAIT_WEAPON_TRAINING = TAT_TRAIT_ENTRY("Weapon Training", 1, "Raises melee combat skill caps from 2 to 3 and grants +3 combat skill points."), \
	TAT_TRAIT_WARRIOR_EXPERT = TAT_TRAIT_ENTRY("Expert Warrior", 3, "Raises melee combat skill caps from 3 to 4 and grants +6 combat skill points for expert-level training."), \
	TRAIT_DODGEEXPERT = TAT_TRAIT_ENTRY("Expert Dodger", 2, "Much better at dodging incoming strikes in light armor or with little armor. Heavy armor is too cumbersome for this style."), \
	TRAIT_PARRYEXPERT = TAT_TRAIT_ENTRY("Expert Parry", 2, "Much better at parrying incoming strikes, with a higher chance to deflect blows using a weapon."), \
	TRAIT_HEAVYARMOR = TAT_TRAIT_ENTRY("Plate Training", 3, "Can move freely in heavy armor."), \
	TRAIT_MEDIUMARMOR = TAT_TRAIT_ENTRY("Maille Training", 2, "Can move freely in medium armor."), \
	TRAIT_NOPAINSTUN = TAT_TRAIT_ENTRY("Enduring", 2, "Pain does not impair you as easily. You can endure more burns before collapsing."), \
	TAT_TRAIT_SAVAGE_SKIN = TAT_TRAIT_ENTRY("Savage Skin", 1, "Starts you with barbarian regenerating skin equipped in the armor slot."), \
	TAT_TRAIT_BODYBUILDER_SKIN = TAT_TRAIT_ENTRY("Bodybuilder Skin", 2, "Starts you with pit-hardened regenerating skin equipped in the armor slot."), \
	TAT_TRAIT_SAVAGE_RAGE = TAT_TRAIT_ENTRY("Savage Rage", 1, "Grants the Rage ability."), \
	TAT_TRAIT_BERSERKER_RAGE = TAT_TRAIT_ENTRY("Berserkers Rage", 2, "Grants the Berserkers Rage ability."), \
	TRAIT_CRITICAL_RESISTANCE = TAT_TRAIT_ENTRY("Critical Resistance", 3, "Your constitution is iron-clad. You can resist the first critical wounds that would fell others, though repeated punishment will overwhelm you."), \
	TRAIT_HARDDISMEMBER = TAT_TRAIT_ENTRY("Hard Dismemberment", 2, "Your limbs are harder to dismember."), \
	TRAIT_STEELHEARTED = TAT_TRAIT_ENTRY("Steelhearted", 1, "Hardened nerves. You do not waiver from the sight of violence in battle."), \
	TRAIT_OUTDOORSMAN = TAT_TRAIT_ENTRY("Outdoorsman", 3, "Experience in the wilds lets you sleep on surfaces like treebranches as if they were beds. Costs 1 Survival point for Residents."), \
	TRAIT_CIVILIZEDBARBARIAN = TAT_TRAIT_ENTRY("Expert Pugilist", 2, "Turns you into a living weapon: stronger unarmed strikes, broader unarmed reach, and much better parrying with bracers, knuckles, or bandages. With Expert Warrior, Unarmed can be raised to level 5."), \
	TAT_TRAIT_BRONZE_SUPPLIER = TAT_TRAIT_ENTRY("Bronze Supplier", 1, "Unlocks bronze-tier weapons."), \
	TAT_TRAIT_SILVER_SUPPLIER = TAT_TRAIT_ENTRY("Silver Supplier", 4, "Unlocks silver-tier weapons."), \
	TAT_TRAIT_STEEL_SUPPLIER = TAT_TRAIT_ENTRY("Steel Supplier", 2, "Unlocks steel-tier weapons."), \
	TAT_TRAIT_MERCENARY_SUPPLIER = TAT_TRAIT_ENTRY("Mercenary Supplier", 2, "Unlocks arms, armor and garb of the mercenary companies."), \
	TAT_TRAIT_RANGED_SUPPLIER = TAT_TRAIT_ENTRY("Ranged Supplier", 1, "Unlocks the ranged supply branch for bows, crossbows, slings and their munitions."), \
	TAT_TRAIT_LEATHER_SUPPLIER = TAT_TRAIT_ENTRY("Leather Supplier", 1, "Unlocks leather gear in all supported slots. Synergy: with Survival 3, leather gear costs 50% less."), \
	TAT_TRAIT_MAIL_SUPPLIER = TAT_TRAIT_ENTRY("Maille Supplier", 1, "Unlocks maille gear in all supported slots. Synergy: with Maille Training, maille gear costs 50% less."), \
	TAT_TRAIT_PLATE_SUPPLIER = TAT_TRAIT_ENTRY("Plate Supplier", 1, "Unlocks plate gear in all supported slots. Synergy: with Plate Training, plate gear costs 50% less."), \
	TRAIT_INTELLECTUAL = TAT_TRAIT_ENTRY("Intellectual", 1, "You have a keen eye and can assess a person's prowess in wit and blade."), \
	TAT_TRAIT_POLYGLOT = TAT_TRAIT_ENTRY("Polyglot", 1, "At spawn, choose one additional language to learn."), \
	TAT_TRAIT_LOOTRAT = TAT_TRAIT_ENTRY("Loot Rat", 1, "Somehow in your journeys or life you collect a lot of different things and exotic treasures. Increase loot points by 10."), \
	TAT_TRAIT_LOOTRAT_2 = TAT_TRAIT_ENTRY("Enormous Rat", 2, "You work on Guild with mountains of gold or you're just a lucky dungeon mudskipper. Increase loot points by 15."), \
	TRAIT_ARCYNE = TAT_TRAIT_ENTRY("Arcyne Training", 1, "Guarantees Arcane 3 and unlocks Arcyne Armament training. Weapon Training, Expert Armament and Expert Warrior raise its cap normally."), \
	TRAIT_JACKOFALLTRADES = TAT_TRAIT_ENTRY("Jack of All Trades", 2, "Skills cost half as much for you to raise."), \
	TAT_TRAIT_MASTER_OF_WANDERING = TAT_TRAIT_ENTRY("Master of Wandering", 2, "Advanced wandering mastery. Gives -1 cost to misc skills, improved to -2 for Adventurers and Wretches."), \
	TAT_TRAIT_PLIANT_RENAME = TAT_TRAIT_ENTRY("Pliant Class Name", 0, "Lets you rename your displayed class while keeping the Pliant prefix. You may use the current class, your active TAT slot name, or custom input."), \
	TRAIT_EMPATH = TAT_TRAIT_ENTRY("Empath", 1, "You can notice when people are in pain."), \
	TRAIT_NOSTINK = TAT_TRAIT_ENTRY("Dead Nose", 1, "Your nose is numb to the smell of decay."), \
	TRAIT_CICERONE = TAT_TRAIT_ENTRY("Cicerone", 1, "You are well-versed in brews and spirits, and can tell them apart at a glance."), \
	TRAIT_SEEPRICES = TAT_TRAIT_ENTRY("Appraiser", 1, "You can tell the prices of things down to the zenny."), \
	TRAIT_GRAVEROBBER = TAT_TRAIT_ENTRY("Experienced Grave Robber", 1, "Your experience with 'post-mortem artifact recovery' helps you resist Necra's curse placed on those who disturb resting places."), \
	TRAIT_PURITAN_ADVENTURER = TAT_TRAIT_ENTRY("Interrogator", 1, "With a silver psycross, you can force the restrained to kneel before a crucifix and proclaim their true allegiance."), \
	TRAIT_DECEIVING_MEEKNESS = TAT_TRAIT_ENTRY("Deceiving Meekness", 1, "People think you are weak. They are mistaken. You have learned to hide your vices and true beliefs from others."), \
	TRAIT_NASTY_EATER = TAT_TRAIT_ENTRY("Inhumen Digestion", 1, "You can eat bad food, and water toxic to humen does not affect you. Costs 1 direction point."), \
	TRAIT_GOODLOVER = TAT_TRAIT_ENTRY("Fabled Lover", 1, "It is a lucky thing to share your bed."), \
	TAT_TRAIT_DIVINE_INITIATE = TAT_TRAIT_ENTRY("Divine Initiate", 1, "Grants miracles and devotion. Additional divine boon traits increase miracle access."), \
	TAT_TRAIT_DIVINE_BOON_1 = TAT_TRAIT_ENTRY("Divine Boon I", 1, "Raises your miracle package by one tier."), \
	TAT_TRAIT_DIVINE_BOON_2 = TAT_TRAIT_ENTRY("Divine Boon II", 2, "Raises your miracle package by one tier."), \
	TAT_TRAIT_DIVINE_BOON_3 = TAT_TRAIT_ENTRY("Divine Boon III", 2, "Raises your miracle package by one tier."), \
	TAT_TRAIT_DIVINE_BLAST = TAT_TRAIT_ENTRY("Divine Blast", 1, "Grants Divine Blast to divine faithful, or Profane Blast to inhumen faithful."), \
	TAT_TRAIT_MAGE_INITIATE = TAT_TRAIT_ENTRY("Mage Initiate", 2, "Grants one minor spell, three utility spells, +1 Arcane, Arcyne Armament training, and a Reading bonus equal to Magic direction points, up to +4. Also grants one extra utility spell per Arcane skill level."), \
	TAT_TRAIT_MAGE_MAJOR_SLOT = TAT_TRAIT_ENTRY("Arcane Major Slot", 2, "Grants +1 major spell slot."), \
	TAT_TRAIT_MAGE_MINOR_SLOT_1 = TAT_TRAIT_ENTRY("Arcane Minor Slot I", 1, "Grants +1 minor spell slot."), \
	TAT_TRAIT_MAGE_MINOR_SLOT_2 = TAT_TRAIT_ENTRY("Arcane Minor Slot II", 1, "Grants +1 minor spell slot."), \
	TAT_TRAIT_MAGE_UTILITY_SLOT = TAT_TRAIT_ENTRY("Arcane Utility Slot", 1, "Grants +1 utility spell slot."), \
	TAT_TRAIT_WITCH_INITIATE = TAT_TRAIT_ENTRY("Witch Initiate", 2, "Grants witch trait, deathsight, and ability to shapeshift yourself into different small creatures. Magic 2 unlocks Old Magick, Miracles 2 unlocks Godsblood, and Magic 1 plus Miracles 1 unlocks Mystagogue."), \
	TRAIT_EXPLOSIVE_SUPPLY = TAT_TRAIT_ENTRY("Explosive Supply", 1, "Grants explosives gifts from your friends. Luck scaled."), \
	TRAIT_BOMBER_EXPERT = TAT_TRAIT_ENTRY("Bomb Expert", 3, "I can more readily prepare bombs through jury-rigged crafting, and I can prepare and handle tripwire traps with greater dexterity. My bombs can also sometimes critically strike certain enemies, causing fatal damage."), \
	TAT_TRAIT_ARTIFACTS_SUPPLIER = TAT_TRAIT_ENTRY("Artifacts Bearer", 3, "You're one of the adventurers with stories about your raids. Now, you have one of the deadliest weapons in Grimmoria."), \
	TAT_TRAIT_RANGED_SYNERGY_BOWS = TAT_TRAIT_ENTRY("Bow Synergy", 1, "Your Ranged direction points automatically raise Bows, limited by the current Bows cap."), \
	TAT_TRAIT_RANGED_SYNERGY_CROSSBOWS = TAT_TRAIT_ENTRY("Crossbow Synergy", 1, "Your Ranged direction points automatically raise Crossbows, limited by the current Crossbows cap."), \
	TAT_TRAIT_RANGED_SYNERGY_SLINGS = TAT_TRAIT_ENTRY("Sling Synergy", 1, "Your Ranged direction points automatically raise Slings, limited by the current Slings cap."), \
	TAT_TRAIT_HUNTER_BEATER = TAT_TRAIT_ENTRY("Beater Hunter", 2, "Polearms cost 1 less to raise. For Residents, each new Melee direction level costs 1 less to a minimum of 1."), \
	TAT_TRAIT_HUNTER_SHOOTER = TAT_TRAIT_ENTRY("Shooter Hunter", 2, "Bows, crossbows and slings can be raised to level 4. For Residents, each new Ranged direction level costs 1 less to a minimum of 1."), \
	TAT_TRAIT_TRAINEE_SMITH = TAT_TRAIT_ENTRY("Trainee Smith", 1, "Reduces the cost of Blacksmithing, Smelting, and the first two levels of Maces by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_ARMORER = TAT_TRAIT_ENTRY("Trainee Armorer", 1, "Reduces the cost of Armorsmithing, Masonry, and the first two levels of Shields by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_WEAPONSMITH = TAT_TRAIT_ENTRY("Trainee Weaponsmith", 1, "Reduces the cost of Weaponsmithing, Engineering, and the first two levels of Swords by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_WOODSMAN = TAT_TRAIT_ENTRY("Trainee Woodsman", 1, "Reduces the cost of Lumberjacking, Carpentry, and the first two levels of Axes by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_SURVIVALIST = TAT_TRAIT_ENTRY("Trainee Survivalist", 1, "Reduces the cost of Butchering, Hunting, and the first two levels of Archery by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_POACHER = TAT_TRAIT_ENTRY("Trainee Poacher", 1, "Reduces the cost of Tracking, Trapmaking, and the first two levels of Crossbows by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_SKULKER = TAT_TRAIT_ENTRY("Trainee Skulker", 1, "Reduces the cost of Sneaking, Lockpicking, and the first two levels of Knives by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_VAGABOND = TAT_TRAIT_ENTRY("Trainee Vagabond", 1, "Reduces the cost of Climbing and the first two levels of Slings by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_RIDER = TAT_TRAIT_ENTRY("Trainee Rider", 1, "Reduces the cost of Riding, Athletics, and the first two levels of Polearms by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_MARINER = TAT_TRAIT_ENTRY("Trainee Mariner", 1, "Reduces the cost of Swimming, Fishing, and the first two levels of Staves by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_CLOTHIER = TAT_TRAIT_ENTRY("Trainee Clothier", 1, "Reduces the cost of Sewing, Skincrafting, and the first two levels of Whips & Flails by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_HOMESTEADER = TAT_TRAIT_ENTRY("Trainee Homesteader", 1, "Reduces the cost of Farming, Cooking, and the first two levels of Wrestling by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_ARTISAN = TAT_TRAIT_ENTRY("Trainee Artisan", 1, "Reduces the cost of Crafting, Pottery, and the first two levels of Unarmed by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_CHIRURGEON = TAT_TRAIT_ENTRY("Trainee Chirurgeon", 1, "Reduces the cost of Medicine, Literacy, and the first two levels of Staves by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_TRAINEE_TROUBADOUR = TAT_TRAIT_ENTRY("Trainee Troubadour", 1, "Reduces the cost of Music, Literacy, and the first two levels of Knives by 1. Does not stack with Resident or other discount traits on the same skill."), \
	TAT_TRAIT_MASTER_OF_CRAFTING = TAT_TRAIT_ENTRY("Master of Handicraft", 2, "Grants +30 peaceful skill points. Costs 2 Skills points; Residents get the first Handicraft/Straying Soul trait free, Traders always pay 1."), \
	TAT_TRAIT_HANDICRAFT_APPRENTICE = TAT_TRAIT_ENTRY("Handicraft Apprentice", 1, "Grants +15 peaceful skill points."), \
	TRAIT_SMITHING_EXPERT = TAT_TRAIT_ENTRY("Expert Forgehand", 3, "Experienced with smithing and engineering. Weaponsmithing, Armorsmithing, Smithing, Smelting, Engineering, Mining, Masonry and Pottery can progress to Legendary levels."), \
	TAT_TRAIT_SKILLED_FORGEHAND = TAT_TRAIT_ENTRY("Skilled Forgehand", 1, "Skilled with forge-work. Smithing, Smelting, Engineering and Masonry can be picked to Master levels."), \
	TAT_TRAIT_SKILLED_ARMORER = TAT_TRAIT_ENTRY("Skilled Armorer", 1, "Skilled with armor repair and fitting. Armorsmithing and Engineering can be picked to Master levels."), \
	TAT_TRAIT_SKILLED_WEAPONSMITH = TAT_TRAIT_ENTRY("Skilled Weaponsmith", 1, "Skilled with weapon work. Weaponsmithing and Engineering can be picked to Master levels."), \
	TAT_TRAIT_SKILLED_ARTISAN = TAT_TRAIT_ENTRY("Skilled Artisan", 1, "Skilled with general craftwork. Crafting and Pottery can be picked to Master levels."), \
	TAT_TRAIT_SKILLED_WOODSMAN = TAT_TRAIT_ENTRY("Skilled Woodsman", 1, "Skilled with timber work. Lumberjacking and Woodwork can be picked to Master levels."), \
	TAT_TRAIT_MASTER_CRAFTSMAN = TAT_TRAIT_ENTRY("Master Craftsman", 1, "Experienced with general craftwork. Crafting, Woodwork and Trapmaking can be picked to Master levels."), \
	TAT_TRAIT_SKILLED_MASON = TAT_TRAIT_ENTRY("Skilled Architect", 1, "Skilled with stone and kiln work. Masonry, Woodwork and Pottery can be picked to Master levels."), \
	TAT_TRAIT_SKILLED_COOK = TAT_TRAIT_ENTRY("Skilled Cook", 1, "Rod and steak, brothers! Cooking, Farming and Fishing can be picked to Master levels."), \
	TRAIT_ALCHEMY_EXPERT = TAT_TRAIT_ENTRY("Expert Alchemist", 2, "Deep, intricate knowledge of the alchemical arts. Alchemy can progress to Legendary levels."), \
	TAT_TRAIT_SKILLED_ALCHEMIST = TAT_TRAIT_ENTRY("Skilled Alchemist", 1, "Skilled with alchemical work. Alchemy can be picked to Master levels."), \
	TRAIT_MEDICINE_EXPERT = TAT_TRAIT_ENTRY("Expert Physicker", 2, "Deep, intricate knowledge of medicine. Medicine can progress to Legendary levels."), \
	TAT_TRAIT_SKILLED_PHYSICKER = TAT_TRAIT_ENTRY("Skilled Physicker", 1, "Skilled with medical practice. Medicine can be picked to Master levels."), \
	TRAIT_HOMESTEAD_EXPERT = TAT_TRAIT_ENTRY("Expert Homesteader", 3, "Experienced with the arts of homesteading. Farming, Mining, Cooking, Fishing, Butchering, Lumberjacking, Masonry and Pottery can progress to Legendary levels. Sewing and Skincrafting can progress to Journeyman levels."), \
	TRAIT_SELF_SUSTENANCE = TAT_TRAIT_ENTRY("Self-Sustenance", 2, "Years of running from the law and living off the land have made you a jack of all trades. All crafting and labor skills can progress to Journeyman levels."), \
	TRAIT_SURVIVAL_EXPERT = TAT_TRAIT_ENTRY("Expert Survivalist", 2, "Experienced with survival in the wild. Cooking, Fishing, Butchering and Skincrafting can progress to Legendary levels. Sewing can progress to Journeyman levels."), \
	TAT_TRAIT_SKILLED_SURVIVALIST = TAT_TRAIT_ENTRY("Skilled Survivalist", 1, "Skilled with survival work. Butchering, Trapmaking and Skincrafting can be picked to Master levels."), \
	TRAIT_SEWING_EXPERT = TAT_TRAIT_ENTRY("Expert Clothier", 2, "Experienced with sewing and leathercraft. Sewing, Skincrafting and Butchering can progress to Legendary levels."), \
	TAT_TRAIT_SKILLED_CLOTHIER = TAT_TRAIT_ENTRY("Skilled Clothier", 1, "Skilled with cloth and leather. Sewing and Skincrafting can be picked to Master levels."), \
	TRAIT_SEEDKNOW = TAT_TRAIT_ENTRY("Seed Knower", 1, "You know which seeds grow which crops."), \
	TAT_TRAIT_CAUTIOUS_FISHER = TAT_TRAIT_ENTRY("Cautious Fisher", 1, "Skilled with rod and net. Fishing can be picked to Master levels."), \
	TRAIT_SQUIRE_REPAIR = TAT_TRAIT_ENTRY("Squire Knowledge", 1, "You can restore gear with time and polish it until it gleams like new."), \
	TAT_TRAIT_SADDLEBORN = TAT_TRAIT_ENTRY("Saddleborn", 1, "You can select and mount a specific mount. Riding can progress to Master levels."), \
	TRAIT_MASTERFUL_HUNTER = TAT_TRAIT_ENTRY("Masterful Hunter", 2, "To hunt well is to know the land. Hunting, Tracking and Butchering can progress to Legendary levels."), \
	TRAIT_EXPERT_HUNTER = TAT_TRAIT_ENTRY("Expert Hunter", 1, "To hunt well is to know the land. You know the common signs of prey and trails."), \
	TAT_TRAIT_STRAYING_SOUL = TAT_TRAIT_ENTRY("Straying Soul", 2, "Grants +21 adventure skill points. Costs 2 Skills points; Residents get the first Handicraft/Straying Soul trait free, Traders always pay 1."), \
	TAT_TRAIT_STRAYING_SOUL_APPRENTICE = TAT_TRAIT_ENTRY("Straying Soul Apprentice", 1, "Grants +10 adventure skill points."), \
	TRAIT_KEENEARS = TAT_TRAIT_ENTRY("Keen Ears", 2, "Enhances hearing, allowing you to recognize voices and hear whispers from farther away."), \
	TAT_TRAIT_HERETIC = TAT_TRAIT_ENTRY("Heretic", 0, "Gain cool HERETIC mark on your face."), \
	TRAIT_RITUALIST = TAT_TRAIT_ENTRY("Ritualist", 2, "Gives God's favour for thy's rituals. Adds ritual chalk to your stash."), \
	TRAIT_TECHNOPHOBE = TAT_TRAIT_ENTRY("Technophobe", -1, "You cannot use Meister devices."), \
	TRAIT_BAD_MOOD = TAT_TRAIT_ENTRY("Bad Mood", -1, "All stress you receive is doubled."), \
	TRAIT_PACIFISM = TAT_TRAIT_ENTRY("Pacifist", -4, "You cannot harm living beings."), \
	TRAIT_CRITICAL_WEAKNESS = TAT_TRAIT_ENTRY("Critical Weakness", -3, "You are far more vulnerable to critical wounds."), \
	TRAIT_NUDIST = TAT_TRAIT_ENTRY("Nudist", -3, "You refuse to wear clothes."), \
	TRAIT_SHIRTLESS = TAT_TRAIT_ENTRY("Shirtless", -1, "For one reason or another, you cannot bear covering yourself from the waist up."), \
	TRAIT_INHUMEN_ANATOMY = TAT_TRAIT_ENTRY("Inhumen Anatomy", -1, "Your anatomy prevents you from wearing hats and boots. Grants +1 direction point as a negative oddity."), \
	TRAIT_DISFIGURED = TAT_TRAIT_ENTRY("Disfigured", 1, "You are unknowned to everyone. Costs 1 direction point."), \
	TRAIT_SPELLCOCKBLOCK = TAT_TRAIT_ENTRY("Bewitched", -1, "You cannot cast spells."), \
	TRAIT_NOSLEEP = TAT_TRAIT_ENTRY("Sleepless", -1, "You cannot fall asleep without drugs or a blow to the head."), \
	TRAIT_NORUN = TAT_TRAIT_ENTRY("No Running", -2, "You cannot run."), \
	TRAIT_NUDE_SLEEPER = TAT_TRAIT_ENTRY("Nude Sleeper", -1, "You can only sleep while fully naked."), \
	TRAIT_EASYDISMEMBER = TAT_TRAIT_ENTRY("Easy Dismemberment", -3, "Your limbs are much easier to dismember."), \
	TRAIT_PERMAMUTE = TAT_TRAIT_ENTRY("Permanent Mute", -2, "You are permanently mute and cannot speak."), \
	TRAIT_NODEF = TAT_TRAIT_ENTRY("No Defense", -4, "You expose yourself completely in battle."), \
	TAT_TRAIT_ACCURSED = TAT_TRAIT_ENTRY("Dendor's Curse", -1, "You're cursed by the Sleeping Volf. Now you're shapshift to lesser creachure every nite.")

#define TAT_TRAIT_STAT_POINT_RULES list( \
	TAT_TRAIT_BONUS_STAT_POOL = TAT_BUILD_STAT_BONUS_EXTRA_STATS, \
)

#define TAT_TRAIT_ITEM_POINT_RULES list( \
	TAT_TRAIT_LOOTRAT = TAT_BUILD_ITEM_BONUS_LOOTRAT, \
	TAT_TRAIT_LOOTRAT_2 = TAT_BUILD_ITEM_BONUS_LOOTRAT_2, \
	TAT_TRAIT_MENTOR = TAT_BUILD_ITEM_BONUS_LOOTRAT \
)

#define TAT_TRAIT_DIRECTION_POINT_RULES list( \
	TAT_TRAIT_MENTOR = 2 \
)

#define TAT_TRAIT_ITEM_UNLOCK_RULES list( \
	TAT_UNLOCK_TYPE_WEAPON_SUPPLY = list(TAT_SUPPLY_BRONZE = TAT_TRAIT_BRONZE_SUPPLIER, TAT_SUPPLY_SILVER = TAT_TRAIT_SILVER_SUPPLIER, TAT_SUPPLY_STEEL = TAT_TRAIT_STEEL_SUPPLIER, TAT_SUPPLY_MERCENARY = TAT_TRAIT_MERCENARY_SUPPLIER, TAT_SUPPLY_ARTIFACTS = TAT_TRAIT_ARTIFACTS_SUPPLIER), \
	TAT_UNLOCK_TYPE_ARMOR_FAMILY = list(TAT_ARMOR_LEATHER = TAT_TRAIT_LEATHER_SUPPLIER, TAT_ARMOR_MAIL = TAT_TRAIT_MAIL_SUPPLIER, TAT_ARMOR_PLATE = TAT_TRAIT_PLATE_SUPPLIER) \
)

#define TAT_TRAIT_SKILL_POINT_RULES list( \
	TAT_TRAIT_WEAPON_TRAINING = list( \
		TAT_SKILL_DOMAIN_COMBAT = 3 \
	), \
	TAT_TRAIT_WARRIOR_EXPERT = list( \
		TAT_SKILL_DOMAIN_COMBAT = TAT_TRAIT_WARRIOR_EXPERT_COMBAT_POINTS \
	), \
	TAT_TRAIT_HANDICRAFT_APPRENTICE = list( \
		TAT_SKILL_DOMAIN_PEACEFUL = 15 \
	), \
	TAT_TRAIT_MASTER_OF_CRAFTING = list( \
		TAT_SKILL_DOMAIN_PEACEFUL = 30 \
	), \
	TAT_TRAIT_STRAYING_SOUL_APPRENTICE = list( \
		TAT_SKILL_DOMAIN_ADVENTURE = 10 \
	), \
	TAT_TRAIT_STRAYING_SOUL = list( \
		TAT_SKILL_DOMAIN_ADVENTURE = 21 \
	) \
)

#define TAT_TRAIT_SKILL_BONUS_RULES list( \
	TRAIT_CIVILIZEDBARBARIAN = list(/datum/skill/combat/unarmed = 1, /datum/skill/combat/wrestling = 1), \
	TAT_TRAIT_SADDLEBORN = list(/datum/skill/misc/riding = 1), \
	TAT_TRAIT_DIVINE_INITIATE = list(/datum/skill/magic/holy = 1), \
	TRAIT_SMITHING_EXPERT = list(/datum/skill/craft/blacksmithing = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/smelting = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/engineering = TAT_SKILL_BASIC_BOOST, /datum/skill/labor/mining = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/masonry = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/ceramics = TAT_SKILL_BASIC_BOOST), \
	TAT_TRAIT_SKILLED_FORGEHAND = list(/datum/skill/craft/blacksmithing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/smelting = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/engineering = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/masonry = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_SKILLED_ARMORER = list(/datum/skill/craft/armorsmithing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/engineering = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_SKILLED_WEAPONSMITH = list(/datum/skill/craft/weaponsmithing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/engineering = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_SKILLED_ARTISAN = list(/datum/skill/craft/crafting = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/ceramics = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_SKILLED_WOODSMAN = list(/datum/skill/labor/lumberjacking = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/carpentry = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_SKILLED_MASON = list(/datum/skill/craft/masonry = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/carpentry = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/ceramics = TAT_SKILL_DISCOUNT_BOOST), \
	TRAIT_ALCHEMY_EXPERT = list(/datum/skill/craft/alchemy = TAT_SKILL_BASIC_BOOST), \
	TAT_TRAIT_SKILLED_ALCHEMIST = list(/datum/skill/craft/alchemy = TAT_SKILL_DISCOUNT_BOOST), \
	TRAIT_MEDICINE_EXPERT = list(/datum/skill/misc/medicine = TAT_SKILL_BASIC_BOOST), \
	TAT_TRAIT_SKILLED_PHYSICKER = list(/datum/skill/misc/medicine = TAT_SKILL_DISCOUNT_BOOST), \
	TRAIT_HOMESTEAD_EXPERT = list(/datum/skill/labor/farming = TAT_SKILL_BASIC_BOOST, /datum/skill/labor/mining = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/cooking = TAT_SKILL_BASIC_BOOST, /datum/skill/labor/fishing = TAT_SKILL_BASIC_BOOST, /datum/skill/labor/butchering = TAT_SKILL_BASIC_BOOST, /datum/skill/labor/lumberjacking = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/masonry = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/ceramics = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/sewing = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/tanning = TAT_SKILL_BASIC_BOOST), \
	TAT_TRAIT_SKILLED_COOK = list(/datum/skill/labor/farming = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/cooking = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/labor/fishing = TAT_SKILL_DISCOUNT_BOOST), \
	TRAIT_SURVIVAL_EXPERT = list(/datum/skill/craft/cooking = TAT_SKILL_BASIC_BOOST, /datum/skill/labor/fishing = TAT_SKILL_BASIC_BOOST, /datum/skill/labor/butchering = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/tanning = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/sewing = TAT_SKILL_BASIC_BOOST), \
	TAT_TRAIT_SKILLED_SURVIVALIST = list(/datum/skill/labor/butchering = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/traps = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/tanning = TAT_SKILL_DISCOUNT_BOOST), \
	TRAIT_SEWING_EXPERT = list(/datum/skill/craft/sewing = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/tanning = TAT_SKILL_BASIC_BOOST, /datum/skill/labor/butchering = TAT_SKILL_BASIC_BOOST), \
	TAT_TRAIT_SKILLED_CLOTHIER = list(/datum/skill/craft/sewing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/tanning = TAT_SKILL_DISCOUNT_BOOST), \
	TRAIT_SEEDKNOW = list(/datum/skill/labor/farming = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_CAUTIOUS_FISHER = list(/datum/skill/labor/fishing = TAT_SKILL_DISCOUNT_BOOST), \
	TRAIT_SQUIRE_REPAIR = list(/datum/skill/craft/armorsmithing = TAT_SKILL_BASIC_BOOST, /datum/skill/craft/weaponsmithing = TAT_SKILL_BASIC_BOOST), \
	TRAIT_SELF_SUSTENANCE = list(/datum/skill/craft/crafting = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/weaponsmithing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/armorsmithing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/blacksmithing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/smelting = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/carpentry = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/masonry = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/traps = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/engineering = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/cooking = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/sewing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/tanning = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/ceramics = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/alchemy = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/labor/farming = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/labor/mining = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/labor/fishing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/labor/butchering = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/labor/lumberjacking = TAT_SKILL_DISCOUNT_BOOST), \
	TRAIT_MASTERFUL_HUNTER = list(/datum/skill/misc/hunting = TAT_SKILL_BASIC_BOOST, /datum/skill/misc/tracking = TAT_SKILL_BASIC_BOOST, /datum/skill/labor/butchering = TAT_SKILL_BASIC_BOOST), \
	TRAIT_EXPERT_HUNTER = list(/datum/skill/misc/hunting = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/misc/tracking = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_HUNTER_BEATER = list(/datum/skill/combat/polearms = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_SMITH = list(/datum/skill/craft/blacksmithing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/smelting = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/maces = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_ARMORER = list(/datum/skill/craft/armorsmithing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/masonry = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/shields = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_WEAPONSMITH = list(/datum/skill/craft/weaponsmithing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/engineering = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/swords = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_WOODSMAN = list(/datum/skill/labor/lumberjacking = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/carpentry = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/axes = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_SURVIVALIST = list(/datum/skill/labor/butchering = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/traps = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/bows = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_POACHER = list(/datum/skill/misc/tracking = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/traps = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/crossbows = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_SKULKER = list(/datum/skill/misc/sneaking = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/misc/lockpicking = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/knives = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_VAGABOND = list(/datum/skill/misc/climbing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/slings = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_RIDER = list(/datum/skill/misc/riding = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/misc/athletics = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/polearms = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_MARINER = list(/datum/skill/misc/swimming = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/labor/fishing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/staves = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_CLOTHIER = list(/datum/skill/craft/sewing = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/tanning = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/whipsflails = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_HOMESTEADER = list(/datum/skill/labor/farming = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/cooking = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/wrestling = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_ARTISAN = list(/datum/skill/craft/crafting = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/craft/ceramics = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/unarmed = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_CHIRURGEON = list(/datum/skill/misc/medicine = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/misc/reading = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/staves = TAT_SKILL_DISCOUNT_BOOST), \
	TAT_TRAIT_TRAINEE_TROUBADOUR = list(/datum/skill/misc/music = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/misc/reading = TAT_SKILL_DISCOUNT_BOOST, /datum/skill/combat/knives = TAT_SKILL_DISCOUNT_BOOST) \
)

#define TAT_TRAIT_SKILL_DISCOUNT_RULES list( \
	TAT_TRAIT_HUNTER_BEATER = list(/datum/skill/combat/polearms), \
	TAT_TRAIT_TRAINEE_SMITH = list(/datum/skill/craft/blacksmithing, /datum/skill/craft/smelting, /datum/skill/combat/maces), \
	TAT_TRAIT_TRAINEE_ARMORER = list(/datum/skill/craft/armorsmithing, /datum/skill/craft/masonry, /datum/skill/combat/shields), \
	TAT_TRAIT_TRAINEE_WEAPONSMITH = list(/datum/skill/craft/weaponsmithing, /datum/skill/craft/engineering, /datum/skill/combat/swords), \
	TAT_TRAIT_TRAINEE_WOODSMAN = list(/datum/skill/labor/lumberjacking, /datum/skill/craft/carpentry, /datum/skill/combat/axes), \
	TAT_TRAIT_TRAINEE_SURVIVALIST = list(/datum/skill/labor/butchering, /datum/skill/craft/traps, /datum/skill/combat/bows), \
	TAT_TRAIT_TRAINEE_POACHER = list(/datum/skill/misc/tracking, /datum/skill/craft/traps, /datum/skill/combat/crossbows), \
	TAT_TRAIT_TRAINEE_SKULKER = list(/datum/skill/misc/sneaking, /datum/skill/misc/lockpicking, /datum/skill/combat/knives), \
	TAT_TRAIT_TRAINEE_VAGABOND = list(/datum/skill/misc/climbing, /datum/skill/combat/slings), \
	TAT_TRAIT_TRAINEE_RIDER = list(/datum/skill/misc/riding, /datum/skill/misc/athletics, /datum/skill/combat/polearms), \
	TAT_TRAIT_TRAINEE_MARINER = list(/datum/skill/misc/swimming, /datum/skill/labor/fishing, /datum/skill/combat/staves), \
	TAT_TRAIT_TRAINEE_CLOTHIER = list(/datum/skill/craft/sewing, /datum/skill/craft/tanning, /datum/skill/combat/whipsflails), \
	TAT_TRAIT_TRAINEE_HOMESTEADER = list(/datum/skill/labor/farming, /datum/skill/craft/cooking, /datum/skill/combat/wrestling), \
	TAT_TRAIT_TRAINEE_ARTISAN = list(/datum/skill/craft/crafting, /datum/skill/craft/ceramics, /datum/skill/combat/unarmed), \
	TAT_TRAIT_TRAINEE_CHIRURGEON = list(/datum/skill/misc/medicine, /datum/skill/craft/alchemy, /datum/skill/combat/staves), \
	TAT_TRAIT_TRAINEE_TROUBADOUR = list(/datum/skill/misc/music, /datum/skill/misc/reading, /datum/skill/combat/knives) \
)

GLOBAL_LIST_INIT(tat_available_traits, list(TAT_AVAILABLE_TRAITS_LIST))
GLOBAL_LIST_INIT(tat_trait_stat_point_rules, TAT_TRAIT_STAT_POINT_RULES)
GLOBAL_LIST_INIT(tat_trait_item_point_rules, TAT_TRAIT_ITEM_POINT_RULES)
GLOBAL_LIST_INIT(tat_trait_direction_point_rules, TAT_TRAIT_DIRECTION_POINT_RULES)
GLOBAL_LIST_INIT(tat_trait_item_unlock_rules, TAT_TRAIT_ITEM_UNLOCK_RULES)
GLOBAL_LIST_INIT(tat_trait_skill_point_rules, TAT_TRAIT_SKILL_POINT_RULES)
GLOBAL_LIST_INIT(tat_trait_skill_bonus_rules, TAT_TRAIT_SKILL_BONUS_RULES)
GLOBAL_LIST_INIT(tat_trait_skill_discount_rules, TAT_TRAIT_SKILL_DISCOUNT_RULES)
