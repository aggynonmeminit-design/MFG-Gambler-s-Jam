extends Node2D

@export var animation_tree : AnimationTree

var actual_hand : Node2D

#=======================================================================================================#

func _ready() -> void:
	process_mode = PROCESS_MODE_DISABLED
	await Global.time(0.01)
	actual_hand = Global.main_game.player_hand
	animation_tree.advance_expression_base_node = actual_hand.get_path()
	process_mode = PROCESS_MODE_ALWAYS

func _send_click_end_signal() -> void:
	SignalBus.emit_signal("player_hand_click_off")


func _physics_process(delta: float) -> void:
	global_position = get_global_mouse_position()
	
