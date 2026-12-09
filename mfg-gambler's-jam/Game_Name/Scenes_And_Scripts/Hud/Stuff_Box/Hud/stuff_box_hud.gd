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
	
	var stuff_screen = STUFF_SCREEN.instantiate()
	
	stuff_screen.follow_viewport_enabled = true
	
	Global.main_game.level_root.add_child(stuff_screen)
	var stuff_screen_pos_offset = stuff_screen_pos.global_position - stuff_screen.get_child(0).size /2 
	stuff_screen.get_child(0).global_position = stuff_screen_pos_offset
	


func _on_stuff_box_btn_pressed() -> void:
	anim.play_backwards("Pop_up")
	_generate_stuff_screen()
