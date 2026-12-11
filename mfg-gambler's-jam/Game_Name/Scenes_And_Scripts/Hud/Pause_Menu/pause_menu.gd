extends Control

@onready var window: Window = %Window
@onready var pause_menu: Panel = $PauseMenu

#==========================================================================#

func _input(event: InputEvent) -> void:
	if Engine.time_scale != 0:
		if event.is_action_pressed("Pause"):
			pause_menu.show()
			mouse_filter = Control.MOUSE_FILTER_STOP
			_modify_game_time_scale(true)



func _modify_game_time_scale(freeze_game : bool) -> void:
	match freeze_game:
		true: Engine.time_scale = 0; AudioServer.playback_speed_scale = 0
		false: Engine.time_scale = 1.0; AudioServer.playback_speed_scale = 1.0



func _on_button_pressed(button_id: String) -> void:
	match button_id.to_lower():
		"resume": _modify_game_time_scale(false)
		"options": window.show()
		"quit": print("IMPLEMENTAR ISSO"); SignalBus.emit_signal("return_to_title")
		
	pause_menu.hide()
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func _on_window_close_requested() -> void:
	window.hide()
	pause_menu.show()
	mouse_filter = Control.MOUSE_FILTER_STOP
