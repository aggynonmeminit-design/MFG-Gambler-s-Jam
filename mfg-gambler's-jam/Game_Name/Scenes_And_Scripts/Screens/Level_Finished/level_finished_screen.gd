extends Control

@export var options_menu_holder : Control

@export var can_open := false

#==========================================================================#

func _on_button_pressed(button_id: String) -> void:
	match button_id.to_lower(): 
		"next_level": Global.main_game._next_level()
		"retry": Global.main_game._reload_level()
		"quit": SignalBus.emit_signal("return_to_title")
	
	hide()
