/atom/movable/screen/stamina/examine_ui(mob/user)
	. = ..()
	if(isliving(user))
		var/mob/living/living_user = user
		var/battered = living_user.get_battered()
		if(battered > 0)
			to_chat(user, span_info("<b>Battered:</b> [round(battered, 0.1)] of my stamina will not come back until I catch my breath."))
