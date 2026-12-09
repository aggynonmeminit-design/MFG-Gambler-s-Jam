extends Control


var slot_placement_markers : Array = []
@onready var main_container: MarginContainer = $TextureRect/Main_Container
var slot_config_array : Array = ["c", 1]

#===============================================================================================================#

func _ready() -> void:
	slot_config_array = Lists.Level_slot_amount.get(Global.main_game.current_level_str)
	
	for i in range(0, _get_first_int_index(slot_config_array), 1):
		_generate_slot_from_config(i)
	


func _generate_slot_from_config(current_array_reference : int) -> void:
	#===============#
	#===== VAR =====#
	#===============#
	var slot_config : SlotConfig = slot_config_array[current_array_reference]
	var thing_amount : int = slot_config_array[_get_first_int_index(slot_config_array) + current_array_reference]
	
	var slot = Slot.new()
	var texture_rect = TextureRect.new()
	var margin_container = MarginContainer.new()
	var animated_button = AnimatedButton.new()
	var marker = Control.new()
	var amount_tag = Label.new()
	
	#============================#
	#===== VALUE DEFINITION =====#
	#============================#
	slot.animated_button = animated_button
	slot.bg = texture_rect
	slot.marker = marker
	
	slot._set_button_bg() # -> colocar algo dentro apenas quando quiser trocar o fundo dos slots
	slot._set_button_icon(slot_config.icon)
	slot._set_custom_minimum() # -> colocar algo dentro apenas quando quiser mudar o tamanho do bg
	
	marker.custom_maximum_size = Vector2.ZERO
	marker.size_flags_horizontal = SIZE_SHRINK_CENTER
	marker.size_flags_vertical = SIZE_SHRINK_CENTER
	margin_container.set_anchors_preset(PRESET_FULL_RECT)
	
	amount_tag.text = str("X", thing_amount)
	amount_tag.add_theme_font_size_override("", 32)
	amount_tag.set_anchors_preset(PRESET_CENTER_BOTTOM)
	amount_tag.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	amount_tag.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	
	
	#=====================#
	#===== ADD CHILD =====#
	#=====================#
	
	main_container.add_child(slot)
	
	slot.add_child(amount_tag)
	slot.add_child(texture_rect)
	slot.add_child(margin_container)
	
	margin_container.add_child(animated_button)
	margin_container.add_child(marker)


## Returns -1 if can't find an int in the array.
func _get_first_int_index(array: Array) -> int:
	for i in array:
		if i is int:
			return array.bsearch(i)
	return -1
