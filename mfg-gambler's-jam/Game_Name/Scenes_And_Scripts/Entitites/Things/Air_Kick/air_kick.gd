extends Thing

#when Roll is in LOS -> Play anim and change speed to Kick_Speed in the AirKick facing vector
@export_subgroup("Nodes")
@export var anim_player : AnimationPlayer
@export var ray_cast    : RayCast2D 
@export var marker_2d   : Marker2D 
@export var rot_slider: HSlider

@export var air_kick: StaticBody2D

var body : Roll
var wait_to_activate := false
signal body_is_in_target_pos

#========================================================================================================================#

func _ready() -> void:
	anim_player.play("In Waiting")


func _on_los_Roll_entered(new_body: Roll) -> void:
	if Global.main_game.play_level_btn_container.level_paused:
		return
	if wait_to_activate == true: return
	body = new_body
	if body == null:
		push_error("AirKick's 'body' is null")
		return
	
	body._get_kicked("Zero")
	
	await body_is_in_target_pos
	SignalBus.emit_signal("kick_go_invis", true)
	anim_player.play("Air Kick")
	
	await anim_player.animation_finished
	if body == null:
		return
	
	if body.has_method("_get_kicked") == false:
		push_error(body)
		return
	var pos =  marker_2d.global_position - ray_cast.global_position
	body._get_kicked("Cranked to 11", pos.normalized())

	wait_to_activate = true
	body = null
	SignalBus.emit_signal("kick_go_invis", false)
	_play_in_waiting_post_kick()
	await get_tree().create_timer(2).timeout
	wait_to_activate = false



func _physics_process(delta: float) -> void:
	marker_2d.position = ray_cast.target_position
	if get_tree().paused == true:
		await SignalBus.pause_game
	if body != null:
		_move_body_to_target_pos(delta)



func _play_in_waiting_post_kick() -> void:
	if Global.main_game.play_level_btn_container.level_paused:
		await SignalBus.level_paused_changed
	await get_tree().create_timer(0.3).timeout
	anim_player.play("In Waiting")



func _move_body_to_target_pos(delta : float) -> void:
	if Global.main_game.play_level_btn_container.level_paused:
		return
	var target = marker_2d.global_position
	if body.global_position != target:
		body.global_position = body.global_position.move_toward(target, delta * 1000)
	else: 
		body_is_in_target_pos.emit()



func _on_los_Roll_exited(_body : Roll) -> void:
	body = null



func _on_h_slider_value_changed(value: float) -> void:
	air_kick.rotation_degrees = rot_slider.value
