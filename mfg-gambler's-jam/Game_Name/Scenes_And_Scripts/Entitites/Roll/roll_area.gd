extends Area2D

@onready var un_player: RigidBody2D = $".."

#===================================================================================================

func can_win() -> bool:
	return true

func can_kick() -> bool:
	return true

func get_kickable_parent() -> RigidBody2D:
	return un_player
