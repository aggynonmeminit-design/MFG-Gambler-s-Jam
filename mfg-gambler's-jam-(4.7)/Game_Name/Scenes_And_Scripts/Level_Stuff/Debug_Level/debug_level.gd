extends Node2D
class_name Level

var roll_spawn_pos            : Vector2
var kick_spawn_pos            : Vector2
var instantiate_stuff_box_hud : bool = true

@export var kick_spawner      : Marker2D
@export var roll_spawner      : Marker2D

#====================================================================================================#

func _ready() -> void:
	_set_spawn_pos()

func _set_spawn_pos() -> void:
	if kick_spawner == null or roll_spawner == null: return
	else:
		roll_spawn_pos = roll_spawner.global_position
		kick_spawn_pos = kick_spawner.global_position
