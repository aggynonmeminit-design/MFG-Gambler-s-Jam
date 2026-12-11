extends Screen

func _on_button_pressed(button_name : String) -> void:
	match button_name.to_lower():
		"play": next_screen = "level_selection"
		"options": next_screen = "options"
		"credits": next_screen = "credits"
		"quit": get_tree().quit(); return
		_: push_error("Button_name not found: ", button_name); return
	
	SignalBus.emit_signal("screen_transition", screen_name, next_screen.to_lower()) 
