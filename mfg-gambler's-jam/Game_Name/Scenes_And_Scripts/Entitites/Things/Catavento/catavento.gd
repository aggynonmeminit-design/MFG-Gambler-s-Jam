extends Thing

@export_subgroup("Nodes")
@export var anim_player : AnimationPlayer
@export var catavento: StaticBody2D
@export var ray_cast: RayCast2D
@export var marker: Marker2D

#===============================================================================================#

func _on_body_entered_area(body: Roll) -> void:
	if Global.main_game.play_level_btn_container.level_paused:
		return
	
	anim_player.play("Spin")
	
	AudioHandler.handle_stream_creation(self, Lists.SFX.get("Swoosh"))
	
	var pos = marker.global_position - ray_cast.global_position
	body._get_kicked("Fast", pos.normalized())



func _physics_process(delta: float) -> void:
	marker.position = ray_cast.target_position



func _on_h_slider_value_changed(value: float) -> void:
	catavento.rotation_degrees = value
