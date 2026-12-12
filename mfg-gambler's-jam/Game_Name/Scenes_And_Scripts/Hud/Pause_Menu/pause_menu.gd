extends Control

@export var options_menu_holder : Control
@onready var pause_menu: Panel = $PauseMenu
@export var can_open := false

#==========================================================================#


func _physics_process(delta: float) -> void:
	_show_or_hide()



func _on_button_pressed(button_id: String) -> void:
	match button_id.to_lower():
		"resume": SignalBus.emit_signal("pause_game", false)
		
		"options":
			options_menu_holder.show()
			can_open = false
			Global.main_game.player_hand.hide()
		
		"quit": SignalBus.emit_signal("pause_game", false); SignalBus.emit_signal("return_to_title")
	
	pause_menu.hide()



func _on_close_options() -> void:
	Global.main_game.player_hand.show()
	options_menu_holder.hide()
	pause_menu.show()



func _show_or_hide() -> void:
	match pause_menu.is_visible_in_tree():
		true: mouse_filter = Control.MOUSE_FILTER_STOP; Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		false: 
			mouse_filter = Control.MOUSE_FILTER_IGNORE
			if !options_menu_holder.is_visible_in_tree():
				Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
