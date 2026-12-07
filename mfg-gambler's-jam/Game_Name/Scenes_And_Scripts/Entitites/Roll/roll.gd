@icon("uid://0yjogpwpy1kc")
extends RigidBody2D
class_name Roll

var current_speed_variation   := "Slow"
var current_speed_multiplier  := 1

@onready var roll_area: Area2D = $RollArea
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@export var animation_player: AnimationPlayer

@export var SpeedVariations : Dictionary = {
	"Zero"          : Vector2.ZERO,
	"Slow"          : Vector2.ONE * 150,
	"Fast"          : Vector2.ONE * 1500,
	"Cranked to 11" : Vector2.ONE * 3000
}
var collision_normal := Vector2.ZERO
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
	
	if current_speed_variation != "Zero":
		AudioHandler.handle_stream_creation(self, Lists.SFX.get("Plin"))
	await get_tree().create_timer(0.3).timeout
	
	if kick_speed != "Zero":
		AudioHandler.handle_stream_creation(self, Lists.SFX.get("Bounce"))
	
	current_speed_variation = kick_speed
	
	_set_speed(vector)
	
	SignalBus.emit_signal("roll_got_kicked")


func _set_speed(vector := Vector2(1, 0)) -> void:
	var velocity = SpeedVariations.get(current_speed_variation) * current_speed_multiplier
	linear_velocity = vector * velocity


func _physics_process(delta: float) -> void:
	if linear_velocity != Vector2.ZERO:
		animation_player.play("Spining")
	else:
		await animation_player.animation_finished
		animation_player.play("RESET")


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if state.linear_velocity.length() > SpeedVariations.get(current_speed_variation).length():
		state.linear_velocity = state.linear_velocity.normalized() * SpeedVariations.get(current_speed_variation)
	
	for i in range(state.get_contact_count()):
		collision_normal = state.get_contact_local_normal(i)


func _on_roll_collide(body: Node2D) -> void:
	ray_cast_2d.look_at(collision_normal)
	_get_kicked(current_speed_variation, collision_normal.normalized())
	print(collision_normal, collision_normal.normalized())
