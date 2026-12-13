extends Area2D

@export var marker_2d: Marker2D

#===================================================================================================

func _on_body_entered(body: Roll) -> void:
	SignalBus.emit_signal("level_finished")
	SignalBus.emit_signal("come_over_here", marker_2d.global_position)
	AudioHandler.handle_stream_creation(self, Lists.SFX.get("Win"))
	
	if scale.y < 0 and body.anim_sprite.scale.y > 0:
		body.anim_sprite.scale.y *= -1
		
