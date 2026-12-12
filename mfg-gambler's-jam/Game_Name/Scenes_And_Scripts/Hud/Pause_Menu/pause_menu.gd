extends Control

@export var options_menu_holder : Control
@export var pause_menu_panel: Panel

@export var can_open := false

#==========================================================================#

func _on_button_pressed(button_id: String) -> void:
	match button_id.to_lower():
		"resume": SignalBus.emit_signal("pause_game", false) 
		
		"options":
			options_menu_holder.show()
			can_open = false
			Global.main_game.player_hand.hide()
		
		"quit": SignalBus.emit_signal("pause_game", false); SignalBus.emit_signal("return_to_title")
	
	pause_menu_panel.hide()



func _on_close_options() -> void:
	Global.main_game.player_hand.show()
	
	options_menu_holder.hide()
	pause_menu_panel.show()
