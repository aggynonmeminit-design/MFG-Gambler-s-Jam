extends Area2D

@export var hand_render_pos_marker: Marker2D
@export var picking_up := false
@export var hovering := false # NÃO SEI COMO FAZER ESSA P#RR4 MUDAR. Fiz com que todos os botões interagíveis que permitem a mudança dessa variável estejam no grupo global "hover_buttons", ai eu to pegando esses botões, conectando um sinal e ai sim trocando o hovering.
var objects_in_area := []

#====================================================================================================================#

func _ready() -> void:
	#for btn in get_tree().get_nodes_in_group("hover_buttons"):
		#if btn is BaseButton:
			#btn.mouse_entered.connect(_on_mouse_entered_btn)
			#btn.mouse_exited.connect(_on_mouse_exited_btn)
	SignalBus.connect("player_hand_hover_on", _on_mouse_entered_btn)
	SignalBus.connect("player_hand_hover_off", _on_mouse_exited_btn)

func _physics_process(delta: float) -> void:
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
	print("fah")
	hovering = true

func _on_mouse_exited_btn() -> void:
	print("not fah")
	hovering = false


func _on_body_entered(body: Node2D) -> void:
	if picking_up == null: return
	if picking_up == true and objects_in_area.size() > 0: return
	objects_in_area.append(body)


func _on_body_exited(body: Node2D) -> void:
	if picking_up == null or picking_up == true: return
	objects_in_area.erase(body)
