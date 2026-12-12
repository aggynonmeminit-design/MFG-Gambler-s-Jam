extends Node2D

func _ready() -> void:
	for child in self.get_children():
		child.queue_free()
