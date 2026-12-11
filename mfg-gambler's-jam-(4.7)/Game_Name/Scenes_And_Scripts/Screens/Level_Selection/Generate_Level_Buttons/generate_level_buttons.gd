extends HBoxContainer

@onready var level_selection: Screen = $"../../../.."

#==========================================================================================================================#

func _ready() -> void:
	for i in get_children():
		i.queue_free()
	
	generate_buttons()



func generate_buttons() -> void:
	for i in Lists.Levels.keys():
		var button := AnimatedButton.new()
		button.custom_minimum_size = Vector2(480, 160)
		button.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
		button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		button.alignment = HORIZONTAL_ALIGNMENT_CENTER
		button.add_theme_font_size_override("", 36)
		button.text = i
		button.connect("pressed", level_selection._on_button_pressed.bind(button.text))
		button.add_to_group("hover_buttons")
		add_child(button)
