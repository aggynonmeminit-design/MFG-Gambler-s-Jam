extends Node
class_name MainGame
#===================================================================================================
#Variables

var current_level : Level = null

@export_category("Nodes")
@export_subgroup("World")
@export var world            : Node2D
@export var level_root       : Node2D
@export var entity_root      : Node2D
@export var effect_root      : Node2D
@export_subgroup("Canvas")
@export var hud_layer        : CanvasLayer
@export var hud_root         : Control
@export var pause_layer      : CanvasLayer
@export var pause_root       : Control
@export var transition_layer : CanvasLayer
@export var transition_root  : Control

#===================================================================================================
#Functions 

func _ready() -> void:
	Global.main_game = self



func _load_level(new_level_pckd_scene: PackedScene = Lists.Levels.get("Test Level")) -> void:
	var new_level := new_level_pckd_scene.instantiate()
	if new_level == null:
		push_error("new_level is null")
		return
	
	world.add_child(new_level)



func _load_level_from_level_name(level_name: String) -> void:
	var level_pckd_scene : PackedScene = Lists.Levels.get(level_name)
	var new_level := level_pckd_scene.instantiate()
	
	if new_level == null:
		push_error("new_level is null")
		return
	
	world.add_child(new_level)
	
