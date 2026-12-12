extends Thing

@export_subgroup("Nodes")
@export var anim_player : AnimationPlayer
@export var ray_cast    : RayCast2D 
@export var marker_2d   : Marker2D 
@export var ufo_target  : Marker2D
@export var ufo: StaticBody2D

var body : Roll 

var wait_to_activate := false
signal body_is_in_target_pos

#========================================================================================================================#

func _ready() -> void:
	anim_player.play("In Waiting")
	SignalBus.connect("player_hand_click", _change_target_visibility)



func _change_target_visibility():
	ufo_target.visible = true



func _on_body_entered_area(new_body: Roll) -> void:
	if Global.main_game.play_level_btn_container.level_paused:
		return
	if wait_to_activate: 
		return
	
	body = new_body
	wait_to_activate = true
	
	if !body:
		push_error("Body is null")
		return
	
	body._get_kicked("Zero")
	if Global.main_game.play_level_btn_container.level_paused:
		await SignalBus.level_paused_changed
	_move_body_to_target_pos()
	
	await body_is_in_target_pos
	
	if !body:
		push_error(body)
		return
	
	if !body.has_method("_get_kicked"):
		push_error(body)
		return
	body._get_kicked("Fast", ray_cast.target_position.normalized())
	body.visible = true
	
	await _play_in_waiting_post_kick()
	anim_player.play("In Waiting")
	body.force_spin = false
	wait_to_activate = false
	



func _play_in_waiting_post_kick() -> void:
	if Global.main_game.play_level_btn_container.level_paused:
		await SignalBus.level_paused_changed
	await get_tree().create_timer(0.3).timeout
	
	var tween = get_tree().create_tween().bind_node(self).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_BACK)
	tween.tween_property(ufo, "global_position", global_position, 0.1)
	
	anim_player.play("In Waiting")



func _move_body_to_target_pos() -> void:
	if Global.main_game.play_level_btn_container.level_paused:
		return
	anim_player.play("Suck")
	
	var target = marker_2d.global_position
	var tween = get_tree().create_tween().bind_node(self).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_BACK)
	tween.tween_property(body, "global_position", target, 1)
	
	body.force_spin = true

	await tween.finished
	
	anim_player.play("In Waiting")
	
	body.visible = false
	
	tween.kill()
	
	tween = get_tree().create_tween().bind_node(self).set_parallel(true).set_ease(Tween.EASE_IN).set_trans(Tween.TRANS_BACK)
	tween.tween_property(ufo, "global_position", ufo_target.global_position, 0.1)
	tween.tween_property(body, "global_position", ufo_target.global_position, 0.1)
	
	await tween.finished
	
	anim_player.play("Suck")
	body_is_in_target_pos.emit()



func _on_body_exited_area(_body : Roll) -> void:
	if _body == body and !wait_to_activate:
		body = null
