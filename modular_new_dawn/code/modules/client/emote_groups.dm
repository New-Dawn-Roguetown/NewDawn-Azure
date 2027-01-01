/client/proc/get_statbrowser_script()
	var/static/script = file2text('html/statbrowser.js') + "\n" + file2text('modular_new_dawn/html/emote_groups.js')
	return script

/client/proc/get_statbrowser_styles()
	var/static/styles = file2text('html/statbrowser.css') + "\n" + file2text('modular_new_dawn/html/emote_groups.css')
	return styles
