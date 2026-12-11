extends AnimatedButton

var game_paused := true:
	set(value):
		game_paused = value
		_change_label(value)

#================================================================================================#
func _enter_tree() -> void:
	_change_label(game_paused)
	SignalBus.emit_signal("pause_game", game_paused)


func _on_anim_button_down() -> void:
	game_paused = !game_paused
	SignalBus.emit_signal("pause_game", game_paused)



func _change_label(value: bool) -> void:
	match value:
		true: text = "PAUSED"
		false: text = "PLAYING"
