extends Node2D


#when Roll is in LOS -> Play anim and change speed to Kick_Speed in the AirKick facing vector
@export_subgroup("Nodes")
@export var anim_player : AnimationPlayer

func _ready() -> void:
	anim_player.play("In Waiting")

func _on_los_Roll_entered(body: Roll) -> void:
	anim_player.play("Air Kick")
	await anim_player.animation_finished
	var vec := global_position *2 - global_position
	if body == null:
		push_error("AirKick's 'body' is null")
		return
	body._get_kicked("Fast", vec.normalized())

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Fullscreen"):
		_on_los_Roll_entered(null)
