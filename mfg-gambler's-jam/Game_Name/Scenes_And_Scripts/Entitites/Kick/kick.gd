@icon("uid://d0n0mky7tir4r")
extends StaticBody2D
class_name Kick

#Chuta o Roll

@export_subgroup("Nodes")
@export var anim_player    : AnimationPlayer 
@export var obstacle_ray   : RayCast2D
@export var ground_ray     : RayCast2D
@export var cpu_particles_2d: CPUParticles2D

@export_subgroup("Variables")

var wait_to_kick        := false #for _kick
@export var kick_speed     := "Fast"
@export var freezed := true
@export var has_gravity := true
var gravity_works : bool = true
#===========================================================================================#

func _ready() -> void:
	if Global.main_game.current_level == null: return
	
	else:
		self.global_position = Global.main_game.current_level.kick_spawn_pos
	
	SignalBus.connect("level_play", _change_freezed_state)
	SignalBus.connect("come_over_here", _handle_level_finished_sequence)
	SignalBus.connect("level_finished", _defy_gravity.bind(false))
	SignalBus.connect("level_finished", _confettiiiii.bind(true))
	SignalBus.connect("kick_go_invis", _turn_invis)
func _handle_level_finished_sequence(roll_pos_to_stop : Vector2):
	await Global.time(1)
	freezed = true
	anim_player.play("To_Win")
	global_position = roll_pos_to_stop - Vector2(100, 0)
	await anim_player.animation_finished
	anim_player.play("Win")



func _change_freezed_state(paused : bool):
	freezed = paused

func _turn_invis(doit: bool) -> void:
	var old_anim 
	match doit:
		true:
			old_anim = anim_player.current_animation
			anim_player.play("Invis")
		false:
			anim_player.play_backwards("Invis")
			await anim_player.animation_finished
			if old_anim:
				anim_player.play(old_anim)
			else:
				anim_player.play("Placeholder")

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
	_gravity()
	if _check_if_can_kick():
		_kick(obstacle_ray.get_collider())
	#move_and_slide()
	if !anim_player.is_playing():
		anim_player.play("Placeholder")



func _gravity():
	if gravity_works == false:
		return
	if has_gravity:
		if !ground_ray.is_colliding():
			position.y += 0.3

func _defy_gravity(elphaba: bool):
	gravity_works = elphaba

func _confettiiiii(doit: bool) -> void:
	cpu_particles_2d.emitting = doit

func _check_if_can_kick() -> bool:
	# pressed play?
	if freezed:
		return false
	# collision detected?
	if !ground_ray.is_colliding() or !obstacle_ray.is_colliding(): return false
	
	# collider detected?
	if obstacle_ray.get_collider() is not Roll: return false
	
	# ground_type allows kick?
	if ground_ray.get_collider().is_in_group("Safe Ground"): return true 
	# "Safe Ground" defines areas that the kick CAN happen. return
	else: return false
