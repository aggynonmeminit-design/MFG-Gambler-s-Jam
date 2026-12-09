extends Control

const STUFF_SCREEN = preload("uid://dhu7mtj1b4cva")
var stuff_screen_pos: Marker2D
@export var anim : AnimationPlayer
#=======================================================================================================================#

func _ready() -> void:
	anim.play("Pop_up")

func _generate_stuff_screen() -> void:
	stuff_screen_pos = Global.main_game.stuff_screen_pos
	Global.main_game.camera2D.global_position = stuff_screen_pos.global_position
	
	var stuff_screen_parent = Node2D.new()
	var stuff_screen_CL = CanvasLayer.new()
	var stuff_screen = STUFF_SCREEN.instantiate()
	
	stuff_screen_CL.follow_viewport_enabled = true
	
	stuff_screen_CL.add_child(stuff_screen)
	stuff_screen_parent.add_child(stuff_screen_CL)
	Global.main_game.level_root.add_child(stuff_screen_parent)
	stuff_screen_parent.global_position = stuff_screen_pos.global_position



func _on_stuff_box_btn_pressed() -> void:
	anim.play_backwards("Pop_up")
	_generate_stuff_screen()
