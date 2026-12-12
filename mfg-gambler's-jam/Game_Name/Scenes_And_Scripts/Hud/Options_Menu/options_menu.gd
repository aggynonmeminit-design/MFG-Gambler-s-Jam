extends Screen

var config := ConfigFile.new()

#==================================================================================================================#

func _ready() -> void:
	#_on_tab_changed(tab_bar.current_tab)
	SignalBus.connect("save_input_actions", save_user_config_file)



func _exit_screen() -> void:
	save_user_config_file()
	if Global.main_game.pause_menu.options_menu_holder.is_visible():
		Global.main_game.pause_menu.options_menu_holder.hide()
		Global.main_game.pause_menu.pause_menu.show()
		Global.main_game.pause_menu._show_or_hide()
		Global.main_game.pause_menu.can_open = true
		return
	
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	
	SignalBus.emit_signal("screen_transition", screen_name, "title_screen")







## essa função tem um problema -> não salva caso tenha 2 keybinds
func save_user_config_file():
	for action in InputMap.get_actions():
		if not str(action).begins_with("ui_"):
			config.set_value("Keybinds", action, InputMap.action_get_events(action))
	
	for bus in AudioServer.bus_count:
		config.set_value("Audio", AudioServer.get_bus_name(bus), AudioServer.get_bus_volume_linear(bus))
	
	config.set_value("General", "Fullscreen", DisplayServer.window_get_mode())
	
	config.save("user://config.cfg")
