extends StaticBody2D

#=========================================================================================#

func _physics_process(delta: float) -> void:
	_update_position()



func _update_position() -> void:
	global_position = get_global_mouse_position()
