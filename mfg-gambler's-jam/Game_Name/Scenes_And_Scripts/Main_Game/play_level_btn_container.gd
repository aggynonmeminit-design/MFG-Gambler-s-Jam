extends MarginContainer

@export var play_level_btn: AnimatedButton
@export var level_paused := true :
	set(value):
		SignalBus.emit_signal("level_paused_changed")
		level_paused = value
		_handle_btn_text()

#============================================================================#

func _ready() -> void:
	_handle_visibility()
	SignalBus.connect("load_level", _handle_visibility.bind(true))
	SignalBus.connect("return_to_title", _handle_visibility.bind(false))
	SignalBus.connect("restart_level", _handle_visibility.bind(true))
	SignalBus.connect("level_finished", _handle_visibility.bind(false))
	_handle_btn_text()



func _handle_visibility(shows := false):
	match shows:
		true: show()
		false: hide(); level_paused = true


func _on_play_level_btn_pressed() -> void:
	if level_paused:
		level_paused = false
		SignalBus.emit_signal("level_do_play_mah_mannnnnn")
		SignalBus.emit_signal("level_play", level_paused)
		return
	
	level_paused = true
	SignalBus.emit_signal("level_play", level_paused)
	SignalBus.emit_signal("restart_level")


func _handle_btn_text():
	match level_paused:
		false: play_level_btn.text = "↺"
		true:  play_level_btn.text = "▶"
