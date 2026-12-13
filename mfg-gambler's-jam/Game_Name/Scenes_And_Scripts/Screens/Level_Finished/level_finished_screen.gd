extends Control

@export var options_menu_holder : Control

@export var can_open := false

#==========================================================================#

func _on_button_pressed(button_id: String) -> void:
	match button_id.to_lower(): 
		"next_level": Global.main_game._unload_level(false); _get_next_level()
		"retry": Global.main_game._reload_level()
		"quit": SignalBus.emit_signal("return_to_title")
	
	hide()



func _get_next_level() -> void:
	var levels := Lists.Levels.keys()
	for level_name in levels:
		if level_name == Global.main_game.current_level_str:
			Global.main_game._load_level(levels.get(levels.find(level_name) + 1))
	
	push_error("fuck, couldnt find level")
