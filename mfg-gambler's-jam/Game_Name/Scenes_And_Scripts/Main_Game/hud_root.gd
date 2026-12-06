extends Control

@onready var button: Button = $Button

func _on_button_pressed() -> void:
	Global.main_game._load_level()
	button.queue_free()
