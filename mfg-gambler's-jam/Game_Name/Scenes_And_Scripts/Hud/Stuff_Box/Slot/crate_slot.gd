extends Control
class_name Slot

@export var animated_button  : AnimatedButton
@export var marker           : Control
@export var bg               : TextureRect
@export var margin_container : MarginContainer
@export var amount_tag       : Label
@export var stuff_box_slot   : Slot

#=======================================================================================================================#

func _set_button_icon(texture : Texture = preload("uid://cjxc4rk0k14xt")) -> void:
	animated_button.icon = texture


func _set_button_bg(texture : Texture = preload("uid://cj8av42v1h4g1")) -> void:
	bg.texture = texture


func _set_custom_minimum(x_y : Vector2 = Vector2(128, 128)):
	custom_minimum_size = x_y
	bg.custom_minimum_size = x_y


#instantiate
