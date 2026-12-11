extends Thing

@export var anim_player: AnimationPlayer
@export var ray_cast: RayCast2D

#===================================================================================================

func _on_body_entered_area(body: Roll) -> void:
	anim_player.stop()
	anim_player.play("Boing")
	
	body._get_kicked("Fast", ray_cast.target_position.normalized())
