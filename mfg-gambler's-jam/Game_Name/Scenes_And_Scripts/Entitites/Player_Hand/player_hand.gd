extends Area2D

#=========================================================================================#
@export var anim: AnimationPlayer

var objects_in_area := []
var picking_up      := false


func _animation():
	print(anim.current_animation)
	match picking_up:
		false:
			if anim.current_animation == "Holding":
				anim.play_backwards("Idle_to_Holding")
				await anim.animation_finished
				anim.play("Idle")
			elif anim.current_animation == "Idle":
				await anim.animation_finished
				anim.play("Idle")
			else:
				anim.play("Idle")
		true:
			if anim.current_animation == "Idle":
				anim.play("Idle_to_Holding")
				await anim.animation_finished
				anim.play("Holding")
			elif anim.current_animation == "Holding":
				anim.play("Holding")
			else:
				anim.play("Holding")

func _physics_process(delta: float) -> void:
	_animation()
	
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

func _on_body_entered(body: Node2D) -> void:
	if picking_up == null:
		return
	if picking_up == true and objects_in_area.size() > 0:
		return
	objects_in_area.append(body)

func _on_body_exited(body: Node2D) -> void:
	if picking_up == null or picking_up == true:
		return
	objects_in_area.erase(body)
