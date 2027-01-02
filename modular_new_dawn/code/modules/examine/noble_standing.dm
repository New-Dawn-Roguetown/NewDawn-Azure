/mob/living/carbon/human/proc/noble_standing_text()
	if(noble_rank <= NOBLE_RANK_NONE)
		return "noble"

	var/rank_text = "<span class='tooltip' title=\"[GLOB.noble_rank_descs[noble_rank]]\">[GLOB.noble_rank_titles[noble_rank]]</span>"
	if(noble_rank == NOBLE_RANK_PEER)
		return "noble [rank_text]"
	return "[rank_text] noble"
