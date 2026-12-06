@icon("uid://hajhvwpp7t2b")
extends RigidBody2D
class_name Kick

@export_subgroup("Nodes")
@export var anim_player    : AnimationPlayer 
@export var obstacle_ray   : RayCast2D
@export var ground_ray     : RayCast2D

@export_subgroup("Variables")
@export var kick_speed     := Vector2.ZERO
@export var walking_speed_factor  := 100.0 # px/second

var can_walk := false

var wait_to_kick        := false #for _kick
var wait_to_check_again := false #for _check_if_can_walk
#===================================================================================================

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	linear_velocity = _get_walk_speed()


func _kick(body : RigidBody2D) -> void:
	if wait_to_kick == true:
		return
	
	wait_to_kick = true
	anim_player.play("Kick")
	await anim_player.animation_finished
	
	if !body.has_method("_get_kicked"):
		push_error("The body ", body, " Doesn't have the method _get_kicked")
		return
	
	
	body._get_kicked(Vector2(walking_speed_factor * kick_speed.x, kick_speed.y))
	await get_tree().create_timer(1).timeout
	wait_to_kick = false


func _get_walk_speed() -> Vector2:
	if can_walk:
		return Vector2(walking_speed_factor, linear_velocity.y)
	return Vector2(0, linear_velocity.y)


func _physics_process(delta: float) -> void:
	_check_if_can_walk()

	if _check_if_can_kick():
		_kick(obstacle_ray.get_collider())


func _check_if_can_walk() -> void:
	if wait_to_check_again == true:
		return
	
	if !obstacle_ray.is_colliding():
		can_walk = true
		wait_to_check_again = false
		return
	else:
		var collider = obstacle_ray.get_collider()
		if _check_if_can_kick():
			wait_to_check_again = true
			can_walk = false
			await SignalBus.roll_got_kicked
			can_walk = true
			wait_to_check_again = false
			return
		if collider is not Roll:
			can_walk = false
			wait_to_check_again = false


func _check_if_can_kick() -> bool:
	# collision detected?
	if !ground_ray.is_colliding() or !obstacle_ray.is_colliding(): 
		return false
	
	# collider detected?
	if obstacle_ray.get_collider() is not Roll:
		return false
	
	# ground_type allows kick?
	if ground_ray.get_collider().is_in_group("Safe Ground"): # "Safe Ground" defines areas that the kick CAN happen.
		return true
	else: 
		return false
		
