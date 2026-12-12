extends Control

@export var anim : AnimationPlayer

const STUFF_SCREEN = preload("uid://dhu7mtj1b4cva")
var stuff_screen_pos: Marker2D
var main_screen_pos: Marker2D
@export var animated_button: AnimatedButton

#=======================================================================================================================#

func _ready() -> void:
	SignalBus.connect("level_play", func (level_paused): 
		animated_button.disabled = !level_paused
		anim.play_backwards("Pop_up")
	)
	
	anim.play("Pop_up")


func _generate_stuff_screen() -> void:
	stuff_screen_pos = Global.main_game.stuff_screen_pos
	main_screen_pos = Global.main_game.main_screen_pos
	
	if Global.main_game.level_root.has_node("StuffScreenLayer"):
		await _go_to_screen()
		return
	
	var stuff_screen = STUFF_SCREEN.instantiate()
	stuff_screen.follow_viewport_enabled = true
	
	
	Global.main_game.level_root.add_child(stuff_screen)
	var stuff_screen_pos_offset = stuff_screen_pos.global_position - stuff_screen.get_child(0).size /2 
	stuff_screen.find_child("StuffScreen").global_position = stuff_screen_pos_offset
	await _go_to_screen()



func _go_to_screen() -> void:
	var tween = get_tree().create_tween().bind_node(self).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_BACK)

	if !tween.step_finished:
		return
	
	match Global.main_game.camera2D.global_position:
		main_screen_pos.global_position: tween.tween_property(Global.main_game.camera2D, "global_position", stuff_screen_pos.global_position,1); SignalBus.emit_signal("change_selection_np_visibility")
		stuff_screen_pos.global_position: tween.tween_property(Global.main_game.camera2D, "global_position", main_screen_pos.global_position,1); SignalBus.emit_signal("going_to_screen"); 
	
	await tween.finished



func _on_stuff_box_btn_pressed() -> void:
	anim.play_backwards("Pop_up")
	await anim.animation_finished
	await _generate_stuff_screen()
	anim.play("Pop_up")
	await anim.animation_finished
