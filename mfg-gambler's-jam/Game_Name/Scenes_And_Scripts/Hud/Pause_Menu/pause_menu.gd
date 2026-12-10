extends Panel

func _input(event: InputEvent) -> void:
	if Engine.time_scale != 0:
		if event.is_action_pressed("Pause"):
			show()
			_modify_game_time_scale(true)



func _modify_game_time_scale(freeze_game : bool) -> void:
	match freeze_game:
		true: Engine.time_scale = 0; AudioServer.playback_speed_scale = 0
		false: Engine.time_scale = 1.0; AudioServer.playback_speed_scale = 1.0



func _on_button_pressed(button_id: String) -> void:
	match button_id.to_lower():
		"resume": hide(); _modify_game_time_scale(false)
		"options": hide(); SignalBus.emit_signal("options")
		"quit": hide(); SignalBus.emit_signal("return_to_title")
