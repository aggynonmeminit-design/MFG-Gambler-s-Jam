extends Node
#===================================================================================================

@export var main_game : MainGame

#===================================================================================================
#Useful functions

func time(t: float) -> void:
	await get_tree().create_timer(t).timeout
