#define SIMPLE_SHADOW_PLANE 10
#define SIMPLE_SHADOW_WALL_RENDER_TARGET "*simple_shadow_walls"
#define SIMPLE_SHADOW_BLUR 5
#define SIMPLE_SHADOW_EDGE_STRENGTH 3
#define SIMPLE_SHADOW_WALL_DIMMING 0.2
#define SIMPLE_SHADOW_RANGE 8

GLOBAL_LIST_EMPTY(simple_shadow_viewers)

/datum/preferences
	var/simple_shadows = TRUE

/client
	var/datum/simple_shadows/simple_shadows

/client/proc/refresh_simple_shadows()
	QDEL_NULL(simple_shadows)
	if(prefs?.simple_shadows && isliving(mob))
		simple_shadows = new(src)

	var/list/plane_masters = mob?.hud_used?.plane_masters
	var/atom/movable/screen/plane_master/shadow_plane = plane_masters?["[SIMPLE_SHADOW_PLANE]"]
	shadow_plane?.backdrop(mob)

/atom/movable/screen/plane_master/simple_shadows
	name = "simple shadows plane master"
	plane = SIMPLE_SHADOW_PLANE
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/atom/movable/screen/plane_master/simple_shadows/backdrop(mob/mymob)
	filters = list()
	if(mymob?.client?.prefs?.simple_shadows)
		filters += GAUSSIAN_BLUR(SIMPLE_SHADOW_BLUR)
		filters += filter(type = "color", color = list( \
			0, 0, 0, 0, \
			0, 0, 0, 0, \
			0, 0, 0, 0, \
			0, 0, 0, SIMPLE_SHADOW_EDGE_STRENGTH, \
			0, 0, 0, 0))
		filters += filter(type = "alpha", \
			render_source = SIMPLE_SHADOW_WALL_RENDER_TARGET, \
			flags = MASK_INVERSE)
		filters += filter(type = "layer", \
			render_source = SIMPLE_SHADOW_WALL_RENDER_TARGET, \
			color = list( \
				0, 0, 0, 0, \
				0, 0, 0, 0, \
				0, 0, 0, 0, \
				0, 0, 0, SIMPLE_SHADOW_WALL_DIMMING, \
				0, 0, 0, 0))

/atom/movable/screen/plane_master/simple_shadow_walls
	name = "simple shadow walls plane master"
	plane = SIMPLE_SHADOW_WALL_PLANE
	render_target = SIMPLE_SHADOW_WALL_RENDER_TARGET
	appearance_flags = PLANE_MASTER
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/turf/proc/update_simple_shadows()
	for(var/datum/simple_shadows/shadows as anything in GLOB.simple_shadow_viewers)
		var/turf/viewer_turf = get_turf(shadows.tracked_mob)
		if(!viewer_turf || viewer_turf.z != z)
			continue
		if(get_dist(viewer_turf, src) <= shadows.get_range())
			shadows.queue_update()

/datum/simple_shadows
	var/client/viewer
	var/mob/living/tracked_mob
	var/image/shadow

/datum/simple_shadows/New(client/viewer)
	. = ..()
	src.viewer = viewer
	tracked_mob = viewer.mob

	shadow = image(loc = null)
	shadow.plane = SIMPLE_SHADOW_PLANE
	shadow.mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	shadow.appearance_flags = RESET_COLOR | RESET_ALPHA | RESET_TRANSFORM
	viewer.images += shadow

	RegisterSignal(viewer, COMSIG_PARENT_QDELETING, PROC_REF(on_tracked_deleted))
	RegisterSignal(tracked_mob, COMSIG_PARENT_QDELETING, PROC_REF(on_tracked_deleted))
	RegisterSignal(tracked_mob, COMSIG_MOVABLE_MOVED, PROC_REF(on_moved))
	GLOB.simple_shadow_viewers += src
	update()

/datum/simple_shadows/Destroy()
	GLOB.simple_shadow_viewers -= src
	if(viewer)
		viewer.images -= shadow
		if(viewer.simple_shadows == src)
			viewer.simple_shadows = null
	viewer = null
	tracked_mob = null
	shadow = null
	return ..()

/datum/simple_shadows/proc/on_tracked_deleted()
	SIGNAL_HANDLER
	qdel(src)

/datum/simple_shadows/proc/on_moved()
	SIGNAL_HANDLER
	update()

/datum/simple_shadows/proc/queue_update()
	addtimer(CALLBACK(src, PROC_REF(update)), world.tick_lag, TIMER_UNIQUE)

/datum/simple_shadows/proc/update()
	if(QDELETED(src))
		return

	var/turf/center = tracked_mob.loc
	var/list/shapes
	if(isturf(center) && can_show_shadows())
		shapes = get_shadow_shapes(center, get_range())
	if(!length(shapes))
		shadow.loc = null
		return

	shadow.overlays = shapes
	shadow.loc = center

/datum/simple_shadows/proc/get_range()
	var/view_offset = max(abs(viewer.pixel_x), abs(viewer.pixel_y))
	return SIMPLE_SHADOW_RANGE + round(view_offset / world.icon_size, 1)

/datum/simple_shadows/proc/can_show_shadows()
	if(tracked_mob.sight & SEE_TURFS)
		return FALSE
	return viewer.eye == tracked_mob

#undef SIMPLE_SHADOW_PLANE
#undef SIMPLE_SHADOW_WALL_PLANE
#undef SIMPLE_SHADOW_WALL_RENDER_TARGET
#undef SIMPLE_SHADOW_BLUR
#undef SIMPLE_SHADOW_EDGE_STRENGTH
#undef SIMPLE_SHADOW_WALL_DIMMING
#undef SIMPLE_SHADOW_RANGE
