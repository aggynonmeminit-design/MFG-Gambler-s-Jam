extends Node
class_name MainGame
#===================================================================================================
#Variables

@export_category("Nodes")
@export_subgroup("World")
@export var world              : Node2D
@export var level_root         : Node2D
@export var entity_root        : Node2D
@export var player_hand_render : Node2D
@export var player_hand        : Node2D
@export var effect_root        : Node2D
@export var camera2D           : Camera2D
@export var stuff_screen_pos   : Marker2D
@export var main_screen_pos    : Marker2D
@export_subgroup("Canvas")
@export var hud_layer          : CanvasLayer
#@export var hud_root          : Control
@export var pause_layer        : CanvasLayer
@export var pause_root         : Control
@export var transition_layer   : CanvasLayer
@export var transition_root    : Control
@export var pause_btn          : Button
@export_category("Values")
@export_subgroup("Level")
@export var current_level      : Level = null
@export var current_level_str  : String = ""


const STUFF_BOX_HUD = preload("uid://eon8t1dq4i2x")
const ROLL = preload("uid://dti2g14gybgvl")
const KICK = preload("uid://ctxk3tc574of1")

#===================================================================================================
#Functions 

func _ready() -> void:
	Global.main_game = self
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN

func _load_level(new_level_name: String = "Debug Level") -> void:
	pause_btn.show()
	var new_level_pckd_scene : PackedScene = Lists.Levels.get(new_level_name)
	var new_level := new_level_pckd_scene.instantiate()
	if new_level == null:
		push_error("new_level is null")
		return
	
	level_root.add_child(new_level)
	current_level = new_level
	current_level_str = new_level_name
	if !new_level.kick_spawn_pos == null:
		var kick_ins = KICK.instantiate()
		var roll_ins = ROLL.instantiate()
		entity_root.add_child(kick_ins)
		entity_root.add_child(roll_ins) 
	
	if !new_level.instantiate_stuff_box_hud == null:
		var stuff_box_hud_ins := STUFF_BOX_HUD.instantiate()
		hud_layer.add_child(stuff_box_hud_ins)
