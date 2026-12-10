extends Control
class_name Slot

@export var animated_button        : AnimatedButton
@export var marker                 : Control
@export var bg                     : TextureRect
@export var amount_tag             : Label
@export var stuff_box_slot         : Slot
@export var selection_nine_patch   : SelectionNinePatch 
@export var thing_to_instantiate   : PackedScene

#===================================================================================================

func _ready() -> void:
	SignalBus.connect("change_selection_np_visibility", _hide_selection_np)


func _set_button_icon(texture : Texture = preload("uid://cjxc4rk0k14xt")) -> void:
	animated_button.icon = texture


func _set_button_bg(texture : Texture = preload("uid://cj8av42v1h4g1")) -> void:
	bg.texture = texture


func _set_custom_minimum(x_y : Vector2 = Vector2(128, 128)):
	custom_minimum_size = x_y
	bg.custom_minimum_size = x_y


func _set_thing_to_instantiate(thing : PackedScene) -> void:
	thing_to_instantiate = thing


func _on_slot_pressed() -> void:
	selection_nine_patch.visible = !selection_nine_patch.visible


func _hide_selection_np() -> void:
	selection_nine_patch.visible = false


func _on_selection_nine_patch_visibility_changed() -> void:
	if selection_nine_patch.visible:
		SignalBus.emit_signal("selected_on", self)
	else: 
		SignalBus.emit_signal("selected_off", self)
