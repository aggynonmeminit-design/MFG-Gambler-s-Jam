@tool
extends NinePatchRect
class_name SelectionNinePatch

const SELECTION_TEXTURE = preload("uid://b0dut0tg3i557")
const SELECTION_NP_SHADER = preload("uid://b803nxqp4gpia")

#=======================================================================================================================#

func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	texture = SELECTION_TEXTURE
	
	region_rect = Rect2(10, 10, 940, 940)
	patch_margin_bottom = 265
	patch_margin_left = 265
	patch_margin_right = 265
	patch_margin_top = 265
	
	var mat := ShaderMaterial.new()
	mat.shader = SELECTION_NP_SHADER
	material = mat
	
	mat.set_shader_parameter("middle_color", Color("00ff0f"))
	mat.set_shader_parameter("middle_replace_color", Color("ffff0005"))
	mat.set_shader_parameter("middle_color_threshold", 0.01)
	
	mat.set_shader_parameter("kick_corner_color", Color("0500ff"))
	mat.set_shader_parameter("kick_corner_replace_color", Color("575757"))
	mat.set_shader_parameter("kick_corner_color_threshold", 0.01)
	
	mat.set_shader_parameter("roll_corner_color", Color("ffe800"))
	mat.set_shader_parameter("roll_corner_replace_color", Color("a884e9"))
	mat.set_shader_parameter("roll_corner_color_threshold", 0.01)
	
	mat.set_shader_parameter("kick_fill_color", Color("ff00fa"))
	mat.set_shader_parameter("kick_fill_replace_color", Color("00000000"))
	mat.set_shader_parameter("kick_fill_color_threshold", 0.01)
	
	mat.set_shader_parameter("roll_fill_color", Color("ff0004"))
	mat.set_shader_parameter("roll_fill_replace_color", Color("00000000"))
	mat.set_shader_parameter("roll_fill_color_threshold", 0.01)
