extends Thing

@export_subgroup("Nodes")
@export var anim_player : AnimationPlayer
@export var ray_cast    : RayCast2D 
@export var extending_glove: StaticBody2D
@export var marker: Marker2D

var body : Roll 

var wait_to_activate := false

#========================================================================================================================#

func _ready() -> void:
	anim_player.play("In Waiting")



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
	
	if !body.has_method("_get_kicked"):
		push_error(body)
		return
	
	await _play_in_waiting_post_kick()
	
	wait_to_activate = false



func _play_in_waiting_post_kick() -> void:
	if Global.main_game.play_level_btn_container.level_paused:
		await SignalBus.level_paused_changed
	anim_player.play("Punch")
	
	AudioHandler.handle_stream_creation(self, preload("uid://bvpon6oqvkpsk"))
	
	var pos = marker.global_position - ray_cast.global_position
	body._get_kicked("Fast", pos.normalized())
	
	await anim_player.animation_finished
	
	anim_player.play("Retreat")
	await anim_player.animation_finished
	
	anim_player.play("In Waiting")

func _physics_process(delta: float) -> void:
	marker.position = ray_cast.target_position

func _on_body_exited_area(_body : Roll) -> void:
	if _body == body and !wait_to_activate:
		body = null


func _on_check_button_toggled(toggled_on: bool) -> void:
	match toggled_on:
		true: extending_glove.scale.x = -1
		false: extending_glove.scale.x = 1
