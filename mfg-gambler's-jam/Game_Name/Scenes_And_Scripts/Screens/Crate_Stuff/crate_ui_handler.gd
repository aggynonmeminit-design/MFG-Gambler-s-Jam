extends Node2D

@export var cam : Camera2D
@onready var main_btn: TextureButton = $CanvasLayer/ButtonHolder/TextureButton

var main_view := "level" :
	set(valor):
		main_view = valor
		_change_focus()
		
var new_texture_normal := preload("uid://cbliau71lvpbk")

#===========================================================================================================================#

func _on_button_pressed(button_id: String, button_node_path: NodePath) -> void:
	match button_id.to_lower():
		"cx":
			print("a")
			main_view = "crate"
		"leave":
			main_view = "level"
			main_btn.texture_normal = new_texture_normal
		_:
			var btn: TextureButton = get_node(button_node_path)
			new_texture_normal = btn.texture_normal



func _change_focus() -> void:
	match main_view.to_lower():
		"level": 
			var tween := get_tree().create_tween().set_trans(Tween.TRANS_SINE)
			tween.tween_property(cam, "position", Vector2(cam.position.x - 1920, cam.position.y), 0.5);
		"crate": 
			var tween := get_tree().create_tween().set_trans(Tween.TRANS_SINE)
			tween.tween_property(cam, "position", Vector2(cam.position.x + 1920, cam.position.y), 0.5);
