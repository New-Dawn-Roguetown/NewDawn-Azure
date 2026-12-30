/obj/item/magnifying_glass/afterattack(atom/target, mob/user, proximity)
	start_chat_box(user)
	. = ..()
	finish_chat_box()

/obj/effect/proc_holder/spell/invoked/diagnose/cast(list/targets, mob/living/user)
	start_chat_box(user)
	. = ..()
	finish_chat_box()
