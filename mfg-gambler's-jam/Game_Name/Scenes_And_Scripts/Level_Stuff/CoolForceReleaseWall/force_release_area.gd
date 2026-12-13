@tool
extends Area2D
class_name ForceRelease
var shit : bool = false

var area : PlayerHand

@export var collision_shape_2d: CollisionShape2D
@export var selection_nine_patch: SelectionNinePatch

func _ready() -> void:
	
	connect("area_entered", _on_area_entered)
	connect("area_exited", _on_area_exited)
	collision_layer = 16
	collision_mask = 16

func _on_area_entered(recieved: PlayerHand) -> void:
	area = recieved
	shit = true

func _on_area_exited(recieved: PlayerHand) -> void:
	area = recieved
	shit = false


func _physics_process(delta: float) -> void:
	selection_nine_patch.scale = Vector2.ONE * 0.2
	selection_nine_patch.size = collision_shape_2d.shape.size * 5
	selection_nine_patch.visible = true
	selection_nine_patch.global_position = collision_shape_2d.global_position - selection_nine_patch.size/10
	match shit:
		true:
			area._force_release(true)
		false:
			pass
