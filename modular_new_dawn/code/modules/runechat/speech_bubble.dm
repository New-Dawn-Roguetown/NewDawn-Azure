#define SPEECH_BUBBLE_FADE_IN (0.2 SECONDS)
#define SPEECH_BUBBLE_HOLD (1.4 SECONDS)
#define SPEECH_BUBBLE_MIN_TYPING_HOLD (0.6 SECONDS)
#define SPEECH_BUBBLE_FADE_OUT (0.4 SECONDS)

/client
	var/list/speech_bubbles

/datum/speech_bubble
	var/image/bubble
	var/client/viewer
	var/atom/speaker
	var/shown_at
	var/fade_timer
	var/fading = FALSE

/datum/speech_bubble/New(image/source, client/viewer)
	. = ..()
	src.viewer = viewer
	speaker = source.loc
	shown_at = world.time

	bubble = image(loc = speaker)
	bubble.appearance = source.appearance
	bubble.alpha = 0
	if(is_speaker_in_sight())
		bubble.plane = GAME_PLANE_HIGHEST

	LAZYADD(viewer.speech_bubbles, src)
	viewer.images += bubble
	RegisterSignal(viewer, COMSIG_PARENT_QDELETING, PROC_REF(on_viewer_deleted))

	animate(bubble, alpha = source.alpha, time = SPEECH_BUBBLE_FADE_IN)
	fade_after(SPEECH_BUBBLE_HOLD)

/datum/speech_bubble/Destroy()
	if(fade_timer)
		deltimer(fade_timer)
	if(viewer)
		LAZYREMOVE(viewer.speech_bubbles, src)
		viewer.images -= bubble
	viewer = null
	speaker = null
	bubble = null
	return ..()

/datum/speech_bubble/proc/is_speaker_in_sight()
	var/mob/viewer_mob = viewer.mob
	if(!viewer_mob)
		return FALSE
	if(speaker == viewer_mob.buckled || speaker == viewer_mob.pulling)
		return TRUE
	return viewer_mob.can_see_cone(speaker)

/datum/speech_bubble/proc/on_viewer_deleted()
	SIGNAL_HANDLER
	qdel(src)

/datum/speech_bubble/proc/fade_after(hold_time)
	if(fade_timer)
		deltimer(fade_timer)
	fade_timer = addtimer(CALLBACK(src, PROC_REF(fade_out)), hold_time, TIMER_STOPPABLE)

/datum/speech_bubble/proc/fade_out()
	if(fading || QDELETED(src))
		return
	fading = TRUE
	fade_timer = null

	animate(bubble, alpha = 0, time = SPEECH_BUBBLE_FADE_OUT)
	QDEL_IN(src, SPEECH_BUBBLE_FADE_OUT)

/client/proc/time_speech_bubble(atom/speaker, shown_at, typing_time)
	for(var/datum/speech_bubble/active_bubble as anything in speech_bubbles)
		if(active_bubble.speaker != speaker || active_bubble.shown_at != shown_at || active_bubble.fading)
			continue
		active_bubble.fade_after(max(typing_time, SPEECH_BUBBLE_MIN_TYPING_HOLD))
		return

/proc/flick_speech_bubble(image/bubble, list/show_to)
	for(var/client/viewer as anything in show_to)
		if(!viewer)
			continue
		for(var/datum/speech_bubble/old_bubble as anything in viewer.speech_bubbles)
			if(old_bubble.speaker == bubble.loc)
				qdel(old_bubble)
		new /datum/speech_bubble(bubble, viewer)

#undef SPEECH_BUBBLE_FADE_IN
#undef SPEECH_BUBBLE_HOLD
#undef SPEECH_BUBBLE_MIN_TYPING_HOLD
#undef SPEECH_BUBBLE_FADE_OUT
