#define TAT_TRAIT_SOURCE "tat_build"
#define TAT_ITEM_SOURCE_PAID "tat"
#define TAT_ITEM_SOURCE_TRAIT "trait"
#define TAT_ITEM_SOURCE_LOADOUT "loadout"

#define TAT_PARTY_LEADER_AURA_RANGE 7
#define TAT_PARTY_LEADER_REFRESH_INTERVAL (2 SECONDS)
#define TAT_PARTY_LEADER_BONUS_CON 1
#define TAT_PARTY_LEADER_BONUS_WIL 1
#define TAT_PARTY_LEADER_MEMBER_CON 1
#define TAT_PARTY_LEADER_LUCK_PER_MEMBER 0.5

#define TAT_STAT_ENTRY(_name, _cost, _base, _min, _max) list("name" = (_name), "cost" = (_cost), "base" = (_base), "min" = (_min), "max" = (_max))
#define TAT_TRAIT_ENTRY(_name, _cost, _desc) list("name" = (_name), "cost" = (_cost), "desc" = (_desc))
#define TAT_ITEM_ENTRY(_name, _cost, _category, _unlock_type, _unlock_key, _slot_group) list("name" = (_name), "cost" = (_cost), "category" = (_category), "unlock_type" = (_unlock_type), "unlock_key" = (_unlock_key), "slot_group" = (_slot_group))

#define TAT_SLOT_COUNT 9
#define TAT_NAME_LENGTH 50
#define TAT_FREE_ITEM_MAXIMUM 10

#define TAT_ROLE_BUCKET_TOWNER "towner"
#define TAT_ROLE_BUCKET_TRADER "trader"
#define TAT_ROLE_BUCKET_ADVENTURER "adventurer"
#define TAT_ROLE_BUCKET_WRETCH "wretch"

#define TAT_TRAIT_WARRIOR_EXPERT "tat_warrior_expert"
#define TAT_TRAIT_WEAPON_TRAINING "tat_weapon_training"
#define TAT_TRAIT_RESIDENT "tat_resident"
#define TAT_TRAIT_MASTER_OF_WANDERING "tat_master_of_wandering"
#define TAT_TRAIT_PLIANT_RENAME "tat_pliant_rename"
#define TAT_TRAIT_SAVAGE_SKIN "tat_savage_skin"
#define TAT_TRAIT_BODYBUILDER_SKIN "tat_bodybuilder_skin"
#define TAT_TRAIT_SAVAGE_RAGE "tat_savage_rage"
#define TAT_TRAIT_BERSERKER_RAGE "tat_berserker_rage"
#define TAT_TRAIT_TRADER_LICENSE "tat_trader_license"
#define TAT_TRAIT_SADDLEBORN "tat_saddleborn"

#define TAT_TRAIT_STEEL_SUPPLIER "tat_steel_supplier"
#define TAT_TRAIT_SILVER_SUPPLIER "tat_silver_supplier"
#define TAT_TRAIT_BRONZE_SUPPLIER "tat_bronze_supplier"
#define TAT_TRAIT_MERCENARY_SUPPLIER "tat_mercenary_supplier"
#define TAT_TRAIT_LEATHER_SUPPLIER "tat_leather_supplier"
#define TAT_TRAIT_MAIL_SUPPLIER "tat_mail_supplier"
#define TAT_TRAIT_RANGED_SUPPLIER "tat_ranged_supplier"
#define TAT_TRAIT_RANGED_SYNERGY_BOWS "tat_ranged_synergy_bows"
#define TAT_TRAIT_RANGED_SYNERGY_CROSSBOWS "tat_ranged_synergy_crossbows"
#define TAT_TRAIT_RANGED_SYNERGY_SLINGS "tat_ranged_synergy_slings"
#define TAT_TRAIT_HUNTER_BEATER "tat_hunter_beater"
#define TAT_TRAIT_HUNTER_SHOOTER "tat_hunter_shooter"
#define TAT_TRAIT_ARTIFACTS_SUPPLIER "tat_artifacts_supplier"
#define TAT_TRAIT_PLATE_SUPPLIER "tat_plate_supplier"
#define TAT_TRAIT_SPELLBLADE "tat_spellblade"
#define TAT_TRAIT_SPELLFIST "tat_spellfist"
#define TAT_TRAIT_EXPERT_ARMAMENT "tat_expert_armament"

#define TAT_TRAIT_BARDIC_INSPIRATION_T1 "tat_bardic_inspiration_t1"
#define TAT_TRAIT_BARDIC_INSPIRATION_T2 "tat_bardic_inspiration_t2"
#define TAT_TRAIT_PARTY_LEADER "tat_party_leader"
#define TAT_TRAIT_BONUS_STAT_POOL "tat_bonus_stat_pool"
#define TAT_TRAIT_WANTED "tat_wanted"
#define TAT_TRAIT_OUTLANDER "tat_outlander"
#define TAT_TRAIT_HERETIC "tat_heretic"
#define TAT_TRAIT_LOOTRAT "tat_lootrat"
#define TAT_TRAIT_LOOTRAT_2 "tat_lootrat_2"
#define TAT_TRAIT_POLYGLOT "tat_polyglot"

#define TAT_TRAIT_DIVINE_INITIATE "tat_divine_initiate"
#define TAT_TRAIT_MAGE_INITIATE "tat_mage_initiate"
#define TAT_TRAIT_WITCH_INITIATE "tat_witch_initiate"
#define TAT_TRAIT_MENTOR "tat_mentor"

#define TAT_TRAIT_DIVINE_BOON_1 "tat_divine_boon_1"
#define TAT_TRAIT_DIVINE_BOON_2 "tat_divine_boon_2"
#define TAT_TRAIT_DIVINE_BOON_3 "tat_divine_boon_3"
#define TAT_TRAIT_DIVINE_BLAST "tat_divine_blast"

#define TAT_TRAIT_MAGE_MAJOR_SLOT "tat_mage_major_slot"
#define TAT_TRAIT_MAGE_MINOR_SLOT_1 "tat_mage_minor_slot_1"
#define TAT_TRAIT_MAGE_MINOR_SLOT_2 "tat_mage_minor_slot_2"
#define TAT_TRAIT_MAGE_UTILITY_SLOT "tat_mage_utility_slot"

#define TAT_WITCH_PATH_OLD_MAGICK "Old Magick"
#define TAT_WITCH_PATH_GODSBLOOD "Godsblood"
#define TAT_WITCH_PATH_MYSTAGOGUE "Mystagogue"

#define TAT_TRAIT_TRAINEE_SMITH "tat_trainee_smith"
#define TAT_TRAIT_TRAINEE_ARMORER "tat_trainee_armorer"
#define TAT_TRAIT_TRAINEE_WEAPONSMITH "tat_trainee_weaponsmith"
#define TAT_TRAIT_TRAINEE_WOODSMAN "tat_trainee_woodsman"
#define TAT_TRAIT_TRAINEE_SURVIVALIST "tat_trainee_survivalist"
#define TAT_TRAIT_TRAINEE_POACHER "tat_trainee_poacher"
#define TAT_TRAIT_TRAINEE_SKULKER "tat_trainee_skulker"
#define TAT_TRAIT_TRAINEE_VAGABOND "tat_trainee_vagabond"
#define TAT_TRAIT_TRAINEE_RIDER "tat_trainee_rider"
#define TAT_TRAIT_TRAINEE_MARINER "tat_trainee_mariner"
#define TAT_TRAIT_TRAINEE_CLOTHIER "tat_trainee_clothier"
#define TAT_TRAIT_TRAINEE_HOMESTEADER "tat_trainee_homesteader"
#define TAT_TRAIT_TRAINEE_ARTISAN "tat_trainee_artisan"
#define TAT_TRAIT_TRAINEE_CHIRURGEON "tat_trainee_chirurgeon"
#define TAT_TRAIT_TRAINEE_TROUBADOUR "tat_trainee_troubadour"

#define TAT_TRAIT_MASTER_OF_CRAFTING "tat_master_of_crafting"
#define TAT_TRAIT_STRAYING_SOUL "tat_straying_soul"
#define TAT_TRAIT_HANDICRAFT_APPRENTICE "tat_handicraft_apprentice"
#define TAT_TRAIT_STRAYING_SOUL_APPRENTICE "tat_straying_soul_apprentice"

#define TAT_TRAIT_SKILLED_FORGEHAND "tat_skilled_forgehand"
#define TAT_TRAIT_SKILLED_ARMORER "tat_skilled_armorer"
#define TAT_TRAIT_SKILLED_WEAPONSMITH "tat_skilled_weaponsmith"
#define TAT_TRAIT_SKILLED_ARTISAN "tat_skilled_artisan"
#define TAT_TRAIT_SKILLED_WOODSMAN "tat_skilled_woodsman"
#define TAT_TRAIT_SKILLED_MASON "tat_skilled_mason"
#define TAT_TRAIT_SKILLED_CLOTHIER "tat_skilled_clothier"
#define TAT_TRAIT_SKILLED_SURVIVALIST "tat_skilled_survivalist"
#define TAT_TRAIT_SKILLED_COOK "tat_skilled_cook"
#define TAT_TRAIT_SKILLED_PHYSICKER "tat_skilled_physicker"
#define TAT_TRAIT_SKILLED_ALCHEMIST "tat_skilled_alchemist"
#define TAT_TRAIT_MASTER_CRAFTSMAN "tat_master_craftsman"

#define TAT_TRAIT_ACCURSED "tat_trait_accursed"
#define TAT_TRAIT_CAUTIOUS_FISHER "tat_cautious_fisher"

GLOBAL_LIST_EMPTY(tat_skill_entry_cache)
