extends Control


var slot_placement_markers   : Array = []
var slot_config_array        : Array = ["c", 1]

@export var main_container  : MarginContainer 
@export var CRATE_SLOT := preload("uid://4loxop0jck35")


#===================================================================================================

func _ready() -> void:
	slot_config_array = Lists.Level_slot_amount.get(Global.main_game.current_level_str)
	
	for i in range(0, _get_first_int_index(slot_config_array), 1):
		print(i)
		_generate_slot_from_config(i)
	


func _generate_slot_from_config(current_array_reference : int) -> void:
	#===============#
	#===== VAR =====#
	#===============#
	var slot_config  : SlotConfig = slot_config_array[current_array_reference]
	var thing_amount : int = slot_config_array[_get_first_int_index(slot_config_array) + current_array_reference]

	var slot = CRATE_SLOT.instantiate()

	#============================#
	#===== VALUE DEFINITION =====#
	#============================#
	
	slot._set_button_bg() # -> colocar algo dentro apenas quando quiser trocar o fundo dos slots
	slot._set_button_icon(slot_config.icon)
	slot._set_custom_minimum() # -> colocar algo dentro apenas quando quiser mudar o tamanho do bg
	
	slot.marker.custom_maximum_size = Vector2.ZERO
	slot.marker.size_flags_horizontal = SIZE_SHRINK_CENTER
	slot.marker.size_flags_vertical = SIZE_SHRINK_CENTER
	slot.margin_container.set_anchors_preset(PRESET_FULL_RECT)
	
	slot.amount_tag.text = str("X", thing_amount)
	slot.amount_tag.add_theme_font_size_override("", 32)
	slot.amount_tag.set_anchors_preset(PRESET_CENTER_BOTTOM)
	slot.amount_tag.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	slot.amount_tag.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	
	
	#=====================#
	#===== ADD CHILD =====#
	#=====================#
	
	main_container.add_child(slot)
	print(slot)

## Returns -1 if can't find an int in the array.
func _get_first_int_index(array: Array) -> int:
	for i in array:
		if i is int:
			return array.find(i)
	return -1
