extends Area2D
class_name PlayerHand

@export var hand_render_pos_marker: Marker2D
@export var picking_up := false
@export var hovering := false
var objects_in_area := []
var click := false
var constant_force
#====================================================================================================================#

func _ready() -> void:
	SignalBus.connect("player_hand_hover_on", _on_mouse_entered_btn)
	SignalBus.connect("player_hand_hover_off", _on_mouse_exited_btn)
	SignalBus.connect("player_hand_click", _on_mouse_click_btn)
	SignalBus.connect("player_hand_click_off", _on_mouse_click_btn_off)
	SignalBus.connect("level_play", _force_dat_shit)
	SignalBus.connect("restart_level", _force_dat_shit.bind(true))
	SignalBus.connect("next_level", _force_dat_shit.bind(true))

func _physics_process(delta: float) -> void:
	if constant_force:
		_force_release(true)
	
	_update_position()
	if picking_up:
		for object in objects_in_area:
			if object.has_method("_get_kicked"):
				object._get_kicked("Zero")
			if "velocity" in object:
				object.velocity = Vector2.ZERO
			
			object.global_position = self.global_position


func _update_position() -> void:
	global_position = get_global_mouse_position()


func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Pick Up"):
		picking_up = true
	if event.is_action_released("Pick Up"):
		picking_up = false


## Returns the local_position of the the intended render position (returns the marker position).
func _get_intended_relative_render_position() -> Vector2:
	return hand_render_pos_marker.position


func _on_mouse_entered_btn() -> void:
	hovering = true


func _on_mouse_exited_btn() -> void:
	#delay the anim so it doesn't change on a quick motion
	hovering = false


func _on_mouse_click_btn() -> void:
	click = true


func _on_mouse_click_btn_off() -> void:
	click = false

func _force_dat_shit(level_paused : bool) -> void:
	constant_force = !level_paused

func _on_body_entered(body: Node2D) -> void:
	if picking_up == null: return
	if picking_up == true and objects_in_area.size() > 0: return
	objects_in_area.append(body)
	print(body)


func _on_body_exited(body: Node2D) -> void:
	if picking_up == null or picking_up == true: return
	objects_in_area.erase(body)
	print(objects_in_area)

func _force_release(doit : bool = false) -> void:
	if doit == false:
		return
	picking_up = false
	for object in objects_in_area:
		objects_in_area.erase(object)
