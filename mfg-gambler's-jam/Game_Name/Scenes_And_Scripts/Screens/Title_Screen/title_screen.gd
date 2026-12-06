extends Control


func _on_button_pressed(button_name : String) -> void:
	match button_name.to_lower():
		"play": pass
		"credits": pass
		"quit": get_tree().quit()
		_: push_error("Button_name not found: ", button_name)
