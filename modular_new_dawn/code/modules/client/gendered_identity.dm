/datum/mob_descriptor/stature
	var/male_form
	var/female_form
	/// Stature that takes the place of this one in saved characters
	var/replaced_by

/datum/mob_descriptor/stature/get_description(mob/living/described)
	if(!male_form)
		return ..()
	if(described?.gender == FEMALE)
		return female_form
	return male_form

/datum/mob_descriptor/stature/man
	name = "Man/Woman"
	male_form = "man"
	female_form = "woman"

/datum/mob_descriptor/stature/woman
	name = "Man/Woman"
	male_form = "man"
	female_form = "woman"
	replaced_by = /datum/mob_descriptor/stature/man

/datum/mob_descriptor/stature/person
	name = "Man/Woman"
	male_form = "man"
	female_form = "woman"
	replaced_by = /datum/mob_descriptor/stature/man

/datum/mob_descriptor/stature/gentleman
	name = "Gentleman/Gentlewoman"
	male_form = "gentleman"
	female_form = "gentlewoman"

/datum/mob_descriptor/stature/gentlewoman
	name = "Gentleman/Gentlewoman"
	male_form = "gentleman"
	female_form = "gentlewoman"
	replaced_by = /datum/mob_descriptor/stature/gentleman

/datum/mob_descriptor/stature/gentleperson
	name = "Gentleman/Gentlewoman"
	male_form = "gentleman"
	female_form = "gentlewoman"
	replaced_by = /datum/mob_descriptor/stature/gentleman

/datum/mob_descriptor/stature/patriarch
	name = "Patriarch/Matriarch"
	male_form = "patriarch"
	female_form = "matriarch"

/datum/mob_descriptor/stature/matriarch
	name = "Patriarch/Matriarch"
	male_form = "patriarch"
	female_form = "matriarch"
	replaced_by = /datum/mob_descriptor/stature/patriarch

/datum/mob_descriptor/stature/hierarch
	name = "Patriarch/Matriarch"
	male_form = "patriarch"
	female_form = "matriarch"
	replaced_by = /datum/mob_descriptor/stature/patriarch

/datum/mob_descriptor/stature/hag
	name = "Codger/Hag"
	male_form = "codger"
	female_form = "hag"

/datum/mob_descriptor/stature/codger
	name = "Codger/Hag"
	male_form = "codger"
	female_form = "hag"
	replaced_by = /datum/mob_descriptor/stature/hag

/datum/mob_descriptor/stature/senior
	name = "Codger/Hag"
	male_form = "codger"
	female_form = "hag"
	replaced_by = /datum/mob_descriptor/stature/hag

/datum/mob_descriptor/stature/elder
	name = "Codger/Hag"
	male_form = "codger"
	female_form = "hag"
	replaced_by = /datum/mob_descriptor/stature/hag

/datum/mob_descriptor/stature/villain
	name = "Villain/Villainess"
	male_form = "villain"
	female_form = "villainess"

/datum/mob_descriptor/stature/villainess
	name = "Villain/Villainess"
	male_form = "villain"
	female_form = "villainess"
	replaced_by = /datum/mob_descriptor/stature/villain

/datum/mob_descriptor/stature/antagonist
	name = "Villain/Villainess"
	male_form = "villain"
	female_form = "villainess"
	replaced_by = /datum/mob_descriptor/stature/villain

/datum/preferences/proc/sync_identity_to_gender()
	if(gender == FEMALE)
		pronouns = SHE_HER
		titles_pref = TITLES_F
	else
		pronouns = HE_HIM
		titles_pref = TITLES_M

/mob/proc/sync_identity_to_gender()
	if(gender == FEMALE)
		pronouns = SHE_HER
		titles_pref = TITLES_F
	else
		pronouns = HE_HIM
		titles_pref = TITLES_M
