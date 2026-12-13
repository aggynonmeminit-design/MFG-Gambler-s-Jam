extends Control

@export var options_menu_holder : Control
@export var next_level_btn: AnimatedButton
@export var can_open := false

#==========================================================================#

func _on_button_pressed(button_id: String) -> void:
	match button_id.to_lower(): 
		"next_level": SignalBus.emit_signal("next_level")
		"retry": SignalBus.emit_signal("restart_level")
		"quit": SignalBus.emit_signal("return_to_title")
	
	hide()
	
	var levels := Lists.Levels.keys()
	if levels.get(levels.find(Global.main_game.current_level_str) + 1) == null:
		next_level_btn.hide()
