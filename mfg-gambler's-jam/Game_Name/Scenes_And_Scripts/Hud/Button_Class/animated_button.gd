extends Button
class_name AnimatedButton

@export var is_hoverable  : bool = true
@export var REST_SCALE    := Vector2.ONE
@export var HOVER_SCALE   := Vector2(1.1, 1.1)
@export var SQUASH_SCALE  := Vector2(1.15, 0.9)

@export var HOVER_TIME    := 0.2
@export var SQUASH_TIME   := 0.1
var _tween: Tween = null

#===================================================================================================

func _ready() -> void:
	print("mah")
	if is_hoverable == true:
		print("butt")
		self.add_to_group("hover_buttons", true)
	offset_transform_enabled = true 
	mouse_entered.connect(_on_anim_button_mouse_entered)
	mouse_exited.connect(_on_anim_button_mouse_exited)
	button_down.connect(_on_anim_button_down)
	button_up.connect(_on_anim_button_up)


func _on_anim_button_mouse_entered() -> void:
	Utils._restart_tween(_tween).tween_property(self, ^"offset_transform_scale", HOVER_SCALE, HOVER_TIME).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	if is_hoverable:
		SignalBus.emit_signal("player_hand_hover_on")

func _on_anim_button_mouse_exited() -> void:
	Utils._restart_tween(_tween).tween_property(self, ^"offset_transform_scale", REST_SCALE, HOVER_TIME).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
	if is_hoverable:
		SignalBus.emit_signal("player_hand_hover_off")

func _on_anim_button_down() -> void:
	var tween: Tween = Utils._restart_tween(_tween)
	tween.tween_property(self, ^"offset_transform_scale", SQUASH_SCALE, SQUASH_TIME).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_QUAD)
	SignalBus.emit_signal("player_hand_click")

func _on_anim_button_up() -> void:
	var tween: Tween = Utils._restart_tween(_tween)
	tween.tween_property(self, ^"offset_transform_scale", HOVER_SCALE, HOVER_TIME).set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT) 
