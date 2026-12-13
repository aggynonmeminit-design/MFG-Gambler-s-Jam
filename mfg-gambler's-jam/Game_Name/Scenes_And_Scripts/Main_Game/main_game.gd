extends Node
class_name MainGame
#===================================================================================================
#Variables

@export_category("Nodes")
@export_subgroup("World")
@export var world                : Node2D
@export var level_root           : Node2D
@export var level_music_root     : Node2D
@export var entity_root          : Node2D
@export var player_hand_render   : Node2D
@export var player_hand          : Node2D
@export var effect_root          : Node2D
@export var camera2D             : Camera2D
@export var stuff_screen_pos     : Marker2D
@export var main_screen_pos      : Marker2D
@export_subgroup("Canvas")
@export var hud_layer            : CanvasLayer
#@export var hud_root            : Control
@export var pause_layer          : CanvasLayer
@export var pause_root           : Control
@export var pause_menu           : Control
@export var transition_layer     : CanvasLayer
@export var transition_root      : Control

@export_category("Values")
@export_subgroup("Level")
@export var current_level           : Level = null
@export var current_level_str       : String = ""
@export var play_level_btn_container: MarginContainer
@export var level_finished_screen   : Control

@export_range(0.1, 1.0, 0.01) var time_scale : float = 1.0
const STUFF_BOX_HUD = preload("uid://eon8t1dq4i2x")
const INVENTORY = preload("uid://rmra76m604oi")
const ROLL = preload("uid://dti2g14gybgvl")
const KICK = preload("uid://ctxk3tc574of1")

#===================================================================================================
#Functions 

func _ready() -> void:
	Global.main_game = self
	Engine.time_scale = time_scale
	main_screen_pos.global_position = camera2D.global_position
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
	SignalBus.connect("return_to_title", _unload_level)
	SignalBus.connect("restart_level", _reload_level)
	SignalBus.connect("pause_game", _freeze_game)
	SignalBus.connect("come_over_here", _handle_level_finished)
	SignalBus.connect("next_level", _next_level)



func _load_level(new_level_name: String = "Debug Level") -> void:
	for i in level_root.get_children():
		if i is Level:
			push_error("Level already instantiated...", i)
			return
	
	var new_level_pckd_scene : PackedScene = Lists.Levels.get(new_level_name)
	var new_level := new_level_pckd_scene.instantiate()
	if new_level == null:
		push_error("new_level is null")
		return
	
	level_root.add_child(new_level)
	current_level = new_level
	current_level_str = new_level_name
	if !new_level.kick_spawn_pos == null:
		var kick_ins = KICK.instantiate()
		var roll_ins = ROLL.instantiate()
		entity_root.add_child(kick_ins)
		entity_root.add_child(roll_ins) 
	
	if !new_level.instantiate_stuff_box_hud == null:
		var stuff_box_hud_ins := STUFF_BOX_HUD.instantiate()
		hud_layer.add_child(stuff_box_hud_ins)
	
	pause_menu.can_open = true
	SignalBus.emit_signal("load_level")
	if level_music_root.get_child_count() == 0:
		AudioHandler.playlist_to_stream_player(level_music_root, load("uid://hgbipwdrj1ic"))
	else:
		if level_music_root.get_child(0).audio_name == "MenuMusic":
			level_music_root.get_child(0).emit_signal("finished")
			print("shiiiit")
			AudioHandler.playlist_to_stream_player(level_music_root, load("uid://hgbipwdrj1ic"))



func _show_or_hide_hand() -> void:
	match pause_menu.pause_menu_panel.is_visible_in_tree():
		true: 
			pause_menu.pause_menu_panel.mouse_filter = Control.MOUSE_FILTER_STOP
		false: 
			pause_menu.pause_menu_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE


## MELHORE ESSE CÓDIGO ASQUEROSO PLS (ainda sim funciona i guess)
## O que eu faria para melhorar: faria tudo relacionado ao level ficar dentro de level_root (não acontece, já que certas coisas ficam em entity_root e em hud_layer)
## Caso tudo ficasse dentro de level_root era só deletar tudo que ta la dentro, mas esse não é o caso
func _unload_level(go_to_main_menu := true) -> void:
	for i in level_root.get_children():
		i.queue_free()
	
	for i in entity_root.get_children():
		if i is Roll or i is Kick or i is Thing:
			i.queue_free()
	
	for i in hud_layer.get_children():
		if i.name == "StuffBoxHud":
			i.queue_free()
	
	play_level_btn_container.level_paused = true
	current_level = null
	current_level_str = ""
	camera2D.global_position = main_screen_pos.global_position
	camera2D.zoom = camera2D.default_zoom
	
	
	if go_to_main_menu:
		for i in level_music_root.get_children():
			i.queue_free()
		
		SignalBus.emit_signal("screen_transition", "", "title_screen")
	
	await Global.time(0.01)



func _next_level() -> void:
	var levels := Lists.Levels.keys()
	for level_name in levels:
		if level_name == current_level_str:
			print(level_name, "    ", current_level_str)
			await _unload_level(false)
			_load_level(levels.get(levels.find(level_name) + 1))
			for i in hud_layer.get_children():
				if i.name == "Inventory":
					i._clear_inventory()
			return



func _reload_level() -> void:
	for i in level_root.get_children():
		i.queue_free()
	
	for i in entity_root.get_children():
		if i is Roll or i is Kick or i is Thing:
			i.queue_free()
	
	for i in hud_layer.get_children():
		if i.name == "StuffBoxHud":
			i.queue_free()
	
	await Global.time(0.01)
	
	camera2D.global_position = main_screen_pos.global_position
	camera2D.zoom = camera2D.default_zoom
	_load_level(current_level_str)



func _handle_level_finished(roll_pos_marker : Vector2) -> void:
	var tween = get_tree().create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_BACK).set_parallel()
	tween.tween_property(camera2D, "global_position", roll_pos_marker, 0.5)
	tween.tween_property(camera2D, "zoom", Vector2(1.5, 1.5), 0.5)
	await tween.finished
	await Global.time(3)
	level_finished_screen.show()



func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Pause") and pause_menu.can_open:
		pause_menu.pause_menu_panel.show()
		_freeze_game(true)
	
	if event.is_action_pressed("Fullscreen"):
		var is_fullscreen: bool = DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN
		var target_mode: int = DisplayServer.WINDOW_MODE_WINDOWED if is_fullscreen else DisplayServer.WINDOW_MODE_FULLSCREEN
		DisplayServer.window_set_mode(target_mode)
		


func _freeze_game(freeze : bool) -> void:
	get_tree().paused = freeze
	if freeze:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	else:
		Input.mouse_mode = Input.MOUSE_MODE_CONFINED_HIDDEN
