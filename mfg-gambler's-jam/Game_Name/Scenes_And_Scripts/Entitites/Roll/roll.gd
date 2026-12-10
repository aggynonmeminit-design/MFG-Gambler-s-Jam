@icon("uid://0yjogpwpy1kc")
extends RigidBody2D
class_name Roll

var current_speed_variation   := "Slow"
var current_speed_multiplier  := 1

@onready var roll_area: Area2D = $RollArea
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@export var anim: AnimationPlayer
@export var anim_sprite: AnimatedSprite2D 
@export var animation_tree: AnimationTree

@export var SpeedVariations : Dictionary = {
	"Zero"          : Vector2.ZERO,
	"Slow"          : Vector2.ONE * 150,
	"Fast"          : Vector2.ONE * 1500,
	"Cranked to 11" : Vector2.ONE * 3000
}
var collision_normal := Vector2.ZERO
var playing_plin := false


const REST_SCALE := Vector2.ONE
const SQUASH_SCALE := Vector2(1.7, 0.6)

const HOVER_TIME := 0.3
const SQUASH_TIME := 0.2
var _tween: Tween = null

@export var paused := false :
	set(value):
		freeze = value
		animation_tree.active = !value
		#fazer animation_tree voltar para o frame atual da animação
		if !value:
			linear_velocity = saved_velocity

var saved_velocity : Vector2
#===================================================================================================

func _ready() -> void:
	if Global.main_game == null: return
	if Global.main_game.current_level == null: return
	else: 
		self.global_position = Global.main_game.current_level.roll_spawn_pos
	
	SignalBus.connect("pause_game", _handle_pause)


func _handle_pause(pause: bool) -> void:
	if pause:
		_save_current_speed_vector()
	paused = pause


func _save_current_speed_vector() -> void:
	saved_velocity = linear_velocity



func _juicy_kick():
	var tween: Tween = Utils._restart_tween(_tween)
	tween.tween_property(anim_sprite, ^"scale", SQUASH_SCALE, SQUASH_TIME).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	tween.tween_property(anim_sprite, ^"scale", REST_SCALE, HOVER_TIME).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT) 


func _get_kicked(kick_speed := "Zero", vector := Vector2(1, 0)) -> void:
	linear_velocity = Vector2.ZERO
	
	if current_speed_variation != "Zero" and !playing_plin:
		AudioHandler.handle_stream_creation(self, Lists.SFX.get("Plin"))
		playing_plin = true
		animation_tree.set_deferred("parameters/conditions/parry", true)
		
	await get_tree().create_timer(0.2).timeout
	
	if kick_speed != "Zero":
		SignalBus.emit_signal("shake_camera", 4, 0.2) #cameraShakeOnBounce; Make it an export var?
		AudioHandler.handle_stream_creation(self, Lists.SFX.get("Bounce"))
		_juicy_kick()
	
	playing_plin = false
	animation_tree.set_deferred("parameters/conditions/parry", false)
	
	current_speed_variation = kick_speed
	
	_set_speed(vector)
	
	SignalBus.emit_signal("roll_got_kicked")


func _set_speed(vector := Vector2(1, 0)) -> void:
	var velocity = SpeedVariations.get(current_speed_variation) * current_speed_multiplier
	linear_velocity = vector * velocity


func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if state.linear_velocity.length() > SpeedVariations.get(current_speed_variation).length():
		state.linear_velocity = state.linear_velocity.normalized() * SpeedVariations.get(current_speed_variation)
	
	for i in range(state.get_contact_count()):
		collision_normal = state.get_contact_local_normal(i)


func _on_roll_collide(body: Node2D) -> void:
	anim_sprite.look_at(collision_normal)
	_get_kicked(current_speed_variation, collision_normal.normalized())
