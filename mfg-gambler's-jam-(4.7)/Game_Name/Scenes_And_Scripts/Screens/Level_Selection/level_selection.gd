extends Screen

func _on_button_pressed(button_string : String) -> void:
	match button_string:
		"return": next_screen = ""; SignalBus.emit_signal("screen_transition", screen_name, next_screen); return
		_: 
			SignalBus.emit_signal("screen_transition", screen_name, "none")
			await SignalBus.middle_of_screen_transition
			Global.main_game._load_level(button_string)
			Global.main_game.hud_layer.add_child(preload("uid://rmra76m604oi").instantiate())
