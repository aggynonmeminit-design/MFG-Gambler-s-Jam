@icon("uid://bkti1ythice5r")
extends RigidBody2D
class_name Roll

var current_speed_variation   := "Zero"
var current_speed_multiplier  := 1

@onready var roll_area: Area2D = $RollArea
@onready var ray_cast_2d: RayCast2D = $RayCast2D

@export var SpeedVariations : Dictionary = {
	"Zero"          : Vector2.ZERO,
	"Slow"          : Vector2.ONE * 150,
	"Fast"          : Vector2.ONE * 1500,
	"Cranked to 11" : Vector2.ONE * 3000
}
#+==========================================================================================================#
#get speed and turn it into a vector, choose which speedvar it should be, send roll towards vector with set speed

func _ready() -> void:
	if Global.main_game == null:
		return
	if Global.main_game.current_level == null:
		return
	else:
		self.global_position = Global.main_game.current_level.roll_spawn_pos

func _get_kicked(kick_speed := "Zero", vector := Vector2(1, 0)) -> void:
	linear_velocity = Vector2.ZERO
	
	await get_tree().create_timer(0.5).timeout
	
	current_speed_variation = kick_speed
	
	_set_speed(vector)
	
	SignalBus.emit_signal("roll_got_kicked")


func _set_speed(vector := Vector2(1, 0)) -> void:
	var velocity = SpeedVariations.get(current_speed_variation) * current_speed_multiplier
	linear_velocity = vector * velocity




func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if state.linear_velocity.length() > SpeedVariations.get(current_speed_variation).length():
		state.linear_velocity = state.linear_velocity.normalized() * SpeedVariations.get(current_speed_variation)


func _on_roll_collide(body: Node2D) -> void:
	ray_cast_2d.look_at(body.global_position)
	_get_kicked(current_speed_variation, ray_cast_2d.get_collision_normal())
