@icon("uid://bkti1ythice5r")
extends RigidBody2D
class_name Roll

var current_speed_variation   := "Zero"
var current_speed_multiplier  := 1


@export var SpeedVariations : Dictionary = {
	"Zero"          : Vector2.ZERO,
	"Slow"          : Vector2.ONE * 150,
	"Fast"          : Vector2.ONE * 1500,
	"Cranked to 11" : Vector2.ONE * 3000
}
#+==========================================================================================================#
#get speed and turn it into a vector, choose which speedvar it should be, send roll towards vector with set speed

func _ready() -> void:
	if Global.main_game.current_level == null:
		return
	else:
		self.global_position = Global.main_game.current_level.roll_spawn_pos
func _get_kicked(kick_speed := "Zero") -> void:
	linear_velocity = Vector2.ZERO
	
	current_speed_variation = kick_speed
	_set_speed()
	
	SignalBus.emit_signal("roll_got_kicked")


func _set_speed(vector := Vector2(1, 0)) -> void:
	var velocity = SpeedVariations.get(current_speed_variation) * current_speed_multiplier
	linear_velocity = vector * velocity




func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if state.linear_velocity.length() > SpeedVariations.get(current_speed_variation).length():
		state.linear_velocity = state.linear_velocity.normalized() * SpeedVariations.get(current_speed_variation)
