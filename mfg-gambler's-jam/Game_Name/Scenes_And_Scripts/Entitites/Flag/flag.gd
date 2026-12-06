extends Area2D

#===================================================================================================

<<<<<<< Updated upstream
func _on_area_entered(area: Area2D) -> void:
	if area == null:
		return
	
=======
func _on_body_entered(body: Roll) -> void:
>>>>>>> Stashed changes
	SignalBus.emit_signal("level_finished")
	print("finished")
