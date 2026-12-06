@icon("uid://bkti1ythice5r")
extends RigidBody2D
class_name Roll

#+==========================================================================================================#

func _get_kicked(kick_speed : Vector2 = Vector2(100, 100)):
	apply_impulse(kick_speed)
	SignalBus.emit_signal("roll_got_kicked")
