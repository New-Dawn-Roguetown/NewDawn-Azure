/mob/living/carbon/human
	var/obj/item/clothing/wear_ring_l

/atom/movable/screen/inventory/ring
	name = "ring"
	icon = 'modular_new_dawn/icons/ring_slots.dmi'
	icon_state = "ring_r"
	icon_empty = "ring_r"
	icon_full = "ring_r_full"
	screen_loc = rogueui_ringr
	slot_id = SLOT_RING
	var/item_offset = 8

/atom/movable/screen/inventory/ring/left
	icon_state = "ring_l"
	icon_empty = "ring_l"
	icon_full = "ring_l_full"
	slot_id = SLOT_RING_L
	item_offset = -8

/atom/movable/screen/inventory/ring/update_icon_state()
	. = ..()
	switch(icon_state)
		if("slotdmg")
			icon_state = "[icon_empty]_damaged"
		if("slotbroke")
			icon_state = "[icon_empty]_broken"

/atom/movable/screen/inventory/ring/add_overlays()
	. = ..()
	if(!hud?.object_overlay || hud.overlay_curloc != src)
		return

	var/mob/user = hud.mymob
	if(!user?.get_active_held_item() || user.get_item_by_slot(slot_id))
		return

	cut_overlay(hud.object_overlay)
	hud.object_overlay.pixel_x = item_offset
	add_overlay(hud.object_overlay)
