extends Node2D
class_name Thing

#when Roll is in LOS -> Play anim and change speed to Kick_Speed in the AirKick facing vector
@export_subgroup("Nodes")
@export var anim_player : AnimationPlayer

func _on_los_Roll_entered(body: Roll) -> void:
	anim_player.play("Air Kick")
	await anim_player.animation_finished
	var vec := global_position *2 - global_position
	body._get_kicked("Fast", vec.normalized())
