extends StaticBody2D

@export var anim_player: AnimationPlayer
## force to apply to the body that enters the spring's area
@export var force_to_apply : Vector2
## the multiplier to the force applied
@export var spring_coeficient : float = 1.0

#==================================================================================================#

func _on_body_entered_area(body: Node2D) -> void:
	if body is not RigidBody2D:
		return
	
	anim_player.stop()
	anim_player.play("Boing")
	body.linear_velocity = Vector2(body.linear_velocity.x, 0)
	body.apply_impulse(force_to_apply * spring_coeficient)
