extends Screen

func _on_button_pressed(button_name : String) -> void:
	match button_name:
		"return": next_screen = ""; SignalBus.emit_signal("screen_transition", screen_name, next_screen); return
		_: 
			SignalBus.emit_signal("screen_transition", screen_name, "none")
			await SignalBus.middle_of_screen_transition
			Global.main_game._load_level_from_level_name(button_name)
