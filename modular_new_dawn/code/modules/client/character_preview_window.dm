#define CHARACTER_PREVIEW_WINDOW "character_preview"
#define CHARACTER_PREVIEW_MAP "character_preview_map"
#define CHARACTER_PREVIEW_SIZE 384

/client
	var/character_preview_created = FALSE

/client/proc/open_character_preview()
	if(!character_preview_created)
		character_preview_created = TRUE
		create_popup(CHARACTER_PREVIEW_WINDOW, "Character Preview", CHARACTER_PREVIEW_SIZE, CHARACTER_PREVIEW_SIZE)
		winset(src, CHARACTER_PREVIEW_WINDOW, "pos=40,200")
		winset(src, CHARACTER_PREVIEW_MAP, "background-color=#000000")
		return

	winshow(src, CHARACTER_PREVIEW_WINDOW, TRUE)

/client/proc/close_character_preview()
	if(character_preview_created)
		close_popup(CHARACTER_PREVIEW_WINDOW)

/datum/preferences/ui_close(mob/user)
	. = ..()
	character_preview_view?.hide_from_client(parent)

/datum/preferences/ui_act_character_creator(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(action != "show_character_preview")
		return ..()

	character_preview_view?.update_body()
	character_preview_view?.display_to_client(parent)
	return CHARACTER_ACT_DATA_UPDATE

/atom/movable/screen/map_view/char_preview/generate_view(map_key)
	return ..(CHARACTER_PREVIEW_MAP)

/atom/movable/screen/map_view/char_preview/display_to_client(client/show_to)
	if(!show_to || !length(preferences?.open_uis))
		return
	if(preferences.current_tab != PREFERENCE_TAB_CHARACTER_CREATOR)
		return

	show_to.open_character_preview()
	return ..()

/atom/movable/screen/map_view/char_preview/hide_from_client(client/hide_from)
	. = ..()
	hide_from?.close_character_preview()

/atom/movable/screen/map_view/char_preview/update_size(grid_size)
	return ..(ROUND_UP(grid_size - 0.1))

/atom/movable/screen/map_view/char_preview/jiggle_map()
	return

/atom/movable/screen/background/char_preview/Initialize(mapload, datum/preferences/preferences)
	. = ..()
	icon = 'icons/hud/map_backgrounds.dmi'
	icon_state = "clear"

/atom/movable/screen/background/char_preview/set_background(bg)
	return

/atom/movable/screen/background/char_preview/cycle_background(right = FALSE)
	return

#undef CHARACTER_PREVIEW_WINDOW
#undef CHARACTER_PREVIEW_MAP
#undef CHARACTER_PREVIEW_SIZE
