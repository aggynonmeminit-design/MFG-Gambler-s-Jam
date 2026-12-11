@icon("uid://d0n0mky7tir4r")
extends StaticBody2D
class_name Kick

#Chuta o Roll

@export_subgroup("Nodes")
@export var anim_player    : AnimationPlayer 
@export var obstacle_ray   : RayCast2D
@export var ground_ray     : RayCast2D

@export_subgroup("Variables")
@export var freeze := false :
	set(value):
		freeze = value
		obstacle_ray.enabled = !value
		if value:
			anim_player.pause() 
		else:
			anim_player.play()

var wait_to_kick        := false #for _kick
@export var kick_speed     := "Fast"

#===========================================================================================#

func _enter_tree() -> void:
	SignalBus.connect("pause_game", _handle_game_paused)



func _ready() -> void:
	if Global.main_game.current_level == null: return
	
	else:
		self.global_position = Global.main_game.current_level.kick_spawn_pos



func _handle_game_paused(paused: bool) -> void:
	freeze = paused



func _kick(body : RigidBody2D) -> void:
	if wait_to_kick == true: return
	wait_to_kick = true
	if !body.has_method("_get_kicked"):
		push_error("The body ", body, " Doesn't have the method _get_kicked") 
		return
	
	anim_player.play("Kick")
	await anim_player.animation_finished
	if !obstacle_ray.is_colliding():
		if !obstacle_ray.get_collider() is Roll:
			wait_to_kick = false
			return
	body._get_kicked(kick_speed)
	await get_tree().create_timer(1).timeout
	wait_to_kick = false



func _physics_process(delta: float) -> void:
	if !freeze:
		_gravity()
		if _check_if_can_kick():
			_kick(obstacle_ray.get_collider())
		#move_and_slide()
		if !anim_player.is_playing():
			anim_player.play("Placeholder")



func _gravity():
	if !ground_ray.is_colliding():
		position.y += 0.3



func _check_if_can_kick() -> bool:
	# collision detected?
	if !ground_ray.is_colliding() or !obstacle_ray.is_colliding(): return false
	
	# collider detected?
	if obstacle_ray.get_collider() is not Roll: return false
	
	# ground_type allows kick?
	if ground_ray.get_collider().is_in_group("Safe Ground"): return true 
	# "Safe Ground" defines areas that the kick CAN happen. return
	else: return false
