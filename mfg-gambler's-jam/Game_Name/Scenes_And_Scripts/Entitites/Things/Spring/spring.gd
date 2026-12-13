extends Thing

@export var spring: StaticBody2D
@export var anim_player: AnimationPlayer
@export var ray_cast: RayCast2D
@export var been_used := false
@export var check_button: CheckButton
@export var marker: Marker2D

#===================================================================================================

func _on_body_entered_area(body: Roll) -> void:
	if Global.main_game.play_level_btn_container.level_paused:
		return
	if been_used: 
		return
	
	anim_player.stop()
	anim_player.play("Boing")
	
	AudioHandler.handle_stream_creation(self, preload("uid://dj1rx6lo3wb7t"))
	
	var pos = marker.global_position - ray_cast.global_position
	body._get_kicked("Fast", pos.normalized())
	
	been_used = true


func _physics_process(delta: float) -> void:
	marker.position = ray_cast.target_position

func _on_check_button_toggled(toggled_on: bool) -> void:
	match toggled_on:
		true: spring.scale.y = -1
		false: spring.scale.y = 1
