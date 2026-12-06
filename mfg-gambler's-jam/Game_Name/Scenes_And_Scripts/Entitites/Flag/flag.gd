extends Area2D

#===================================================================================================

func _on_area_entered(area: Area2D) -> void:
	if area == null:
		return
	
	SignalBus.emit_signal("level_finished")
	print("finished")
