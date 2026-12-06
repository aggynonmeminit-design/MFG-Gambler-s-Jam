extends Area2D

#===================================================================================================

func _area_entered(area: Area2D) -> void:
	if area == null:
		return
	
	
	SignalBus.emit_signal("level_finished")
	print("finished")
