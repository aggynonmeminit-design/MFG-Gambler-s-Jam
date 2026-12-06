@icon("uid://hajhvwpp7t2b")
extends RigidBody2D
class_name Kick
@export_subgroup("Nodes")
@export var anim_player: AnimationPlayer 
@export_subgroup("Variables")
@export var kick_speed : Vector2 = Vector2.ZERO
@export var walking_speed := 100.0 # px/second

var can_walk := true 

#===================================================================================================

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	linear_velocity = deliver_velocity()



func kick(body : RigidBody2D) -> void:
	anim_player.play("Kick")
	await anim_player.animation_finished
	body.apply_impulse(Vector2(walking_speed * kick_speed.x, kick_speed.y))



func deliver_velocity() -> Vector2:
	if can_walk:
		return Vector2(walking_speed, linear_velocity.y)
	return Vector2(0, linear_velocity.y)



func _on_body_entered(area: Area2D) -> void:
	if !area.has_method("can_kick") and !area.has_method("get_kickable_parent"):
		return
	
	kick(area.get_kickable_parent())
