extends Thing

@export var anim_player: AnimationPlayer
@export var ray_cast: RayCast2D
@export var been_used := false

#===================================================================================================

func _on_body_entered_area(body: Roll) -> void:
	if Global.main_game.play_level_btn_container.level_paused:
		return
	if been_used: 
		return
	anim_player.stop()
	anim_player.play("Boing")
	AudioHandler.handle_stream_creation(self, preload("uid://dj1rx6lo3wb7t"))
	body._get_kicked("Fast", ray_cast.target_position.normalized())
	been_used = true
