extends Control


var slot_placement_markers          : Array = []
var slot_placement_marker_positions : Array = []
var slot_placement_marker_rotations : Array = []
var slot_config_array               : Array = ["c", 1]

@export var slot_placement_marker_positions_left : Array[Control]

@export var main_container  : MarginContainer 
@export var CRATE_SLOT := preload("uid://4loxop0jck35")
@export var slot_placement_markers_node: Control
@export var selection_manager : Control

#===================================================================================================

func _ready() -> void:
	slot_config_array = Lists.Level_slot_amount.get(Global.main_game.current_level_str)
	
	#for child in slot_placement_markers_node.get_children():
		#slot_placement_markers.append(child)
		#
	#for placement in slot_placement_markers:
		#slot_placement_marker_positions.append(placement.global_position)
		#slot_placement_marker_rotations.append(placement.rotation)
	#
	#slot_placement_marker_positions_left = slot_placement_marker_positions
	#slot_placement_marker_rotations_left = slot_placement_marker_rotations

	for i in range(0, _get_first_int_index(slot_config_array), 1):
		_generate_slot_from_config(i)
		


func _generate_slot_from_config(current_array_reference : int) -> void:
	#var control_for_transform_purposes := Control.new()
	var slot_config  : SlotConfig = slot_config_array[current_array_reference]
	var thing_amount : int = slot_config_array[_get_first_int_index(slot_config_array) + current_array_reference]
	
	var slot = CRATE_SLOT.instantiate()
	
	slot._set_button_bg() # -> colocar algo dentro apenas quando quiser trocar o fundo dos slots
	slot._set_button_icon(slot_config.icon)
	slot._set_custom_minimum() # -> colocar algo dentro apenas quando quiser mudar o tamanho do bg
	slot._set_thing_to_instantiate(slot_config.thing)
	
	slot.marker.custom_maximum_size = Vector2.ZERO
	slot.marker.size_flags_horizontal = SIZE_SHRINK_CENTER
	slot.marker.size_flags_vertical = SIZE_SHRINK_CENTER
	
	if thing_amount > 1:
		slot.amount_tag.text = str("X", thing_amount)
		slot.amount_tag.add_theme_font_size_override("", 32)
	else:
		slot.amount_tag.hide()
	
	for placement_marker in slot_placement_markers_node.get_children():
		if placement_marker.get_child_count() == 0:
			
			slot_placement_marker_positions_left.append(placement_marker)
			
	
	var random = slot_placement_marker_positions_left.pick_random()
	slot_placement_marker_positions_left.clear()
	random.add_child(slot)



func _get_first_int_index(array: Array) -> int:
	for i in array:
		if i is int:
			return array.find(i)
	return -1
