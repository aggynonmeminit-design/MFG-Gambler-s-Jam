@icon("uid://hajhvwpp7t2b")
extends RigidBody2D
class_name Kick

#Chuta o Roll


@export_subgroup("Nodes")
@export var anim_player    : AnimationPlayer 
#@export var obstacle_ray   : RayCast2D
#@export var ground_ray     : RayCast2D
#
@export_subgroup("Variables")

var wait_to_kick        := false #for _kick
#===================================================================================================

@export var kick_speed     := Vector2(10, -500)

var wait_to_kick        := false #for _kick
#===================================================================================================

func _kick(body : RigidBody2D) -> void:
	if wait_to_kick == true:
		return
	
	if !body.has_method("_get_kicked"):
		push_error("The body ", body, " Doesn't have the method _get_kicked")
		return
	
	body._get_kicked(kick_speed)
	await get_tree().create_timer(1).timeout
	wait_to_kick = false

func _physics_process(delta: float) -> void:
	if _check_if_can_kick():
		_kick(obstacle_ray.get_collider())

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
		can_kick = false
