extends Screen


func _ready() -> void:
	SignalBus.connect("return_to_title", _returned_to_title)
	await get_tree().create_timer(0.01).timeout
	_returned_to_title()


func _returned_to_title():
	if Global.main_game.level_music_root.get_child_count() == 0:
		AudioHandler.playlist_to_stream_player(Global.main_game.level_music_root, load("uid://c2f27x6hgo40l"))
	else:
		if Global.main_game.level_music_root.get_child(0).audio_name == "LevelMusic":
			AudioHandler.playlist_to_stream_player(Global.main_game.level_music_root, load("uid://c2f27x6hgo40l"))


func _on_button_pressed(button_name : String) -> void:
	match button_name.to_lower():
		"play": next_screen = "level_selection"
		"options": next_screen = "options"
		"credits": next_screen = "credits"
		"quit": get_tree().quit(); return
		_: push_error("Button_name not found: ", button_name); return
	
	SignalBus.emit_signal("screen_transition", screen_name, next_screen.to_lower()) 
