/proc/new_dawn_theme_css(common_window = FALSE)
	var/static/common_css = file2text('modular_new_dawn/html/common_window.css')
	var/static/theme_css = file2text('modular_new_dawn/html/theme.css')

	if(common_window)
		return "<style>[theme_css][common_css]</style>"
	return "<style>[theme_css]</style>"
