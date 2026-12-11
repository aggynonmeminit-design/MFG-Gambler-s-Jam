extends Control

@export var options_menu_holder : Control
@onready var pause_menu: Panel = $PauseMenu
@export var can_open := false

#==========================================================================#

func _input(event: InputEvent) -> void:
	if options_menu_holder.visible == false:
		if event.is_action_pressed("Pause") and can_open:
			options_menu_holder.show()
			_show_or_hide()
			_freeze_game(true)



func _freeze_game(freeze_game : bool) -> void:
	get_tree().paused = freeze_game
	#match freeze_game:
	#	true: Engine.time_scale = 0; AudioServer.playback_speed_scale = 0
	#	false: Engine.time_scale = 1.0; AudioServer.playback_speed_scale = 1.0



func _on_button_pressed(button_id: String) -> void:
	match button_id.to_lower():
		"resume": _freeze_game(false)
		
		"options":
			options_menu_holder.show() 
			Global.main_game.player_hand.hide() 
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		
		"quit": _freeze_game(false); SignalBus.emit_signal("return_to_title")
	
	pause_menu.hide()
	_show_or_hide()


func _on_close_options() -> void:
	Global.main_game.player_hand.show()
	options_menu_holder.hide()
	pause_menu.show()
	_show_or_hide()


func _show_or_hide() -> void:
	match pause_menu.is_visible_in_tree():
		true: mouse_filter = Control.MOUSE_FILTER_STOP
		false: mouse_filter = Control.MOUSE_FILTER_IGNORE
