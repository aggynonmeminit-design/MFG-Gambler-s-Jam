extends Area2D

@export var marker_2d: Marker2D

#===================================================================================================

func _on_body_entered(body: Roll) -> void:
	SignalBus.emit_signal("level_finished", marker_2d.global_position)
