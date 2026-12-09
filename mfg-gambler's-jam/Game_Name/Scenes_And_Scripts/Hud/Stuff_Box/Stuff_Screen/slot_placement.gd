extends Marker2D

@export var stuff_screen : Control 


func _ready() -> void:
	stuff_screen.slot_placement_markers.append(self)
