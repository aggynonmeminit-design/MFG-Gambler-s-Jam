extends AudioStreamPlayer
class_name AudioPlayer

@export var time_until_played := 0.0
@export var audio_name : String

#================================================================================================================================================#

func _ready() -> void:
	connect("finished", delete_self)
	
	if time_until_played > 0.0:
		await time(time_until_played)
	
	play()



func time(t: float):
	await get_tree().create_timer(t).timeout



func delete_self():
	print(name, " was freed")
	queue_free()
