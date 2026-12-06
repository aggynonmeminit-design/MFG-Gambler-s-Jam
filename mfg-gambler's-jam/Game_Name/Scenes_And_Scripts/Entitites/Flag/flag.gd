extends Area2D

#===================================================================================================

func _on_body_entered(body: Roll) -> void:
	SignalBus.emit_signal("level_finished")
	print("finished")
