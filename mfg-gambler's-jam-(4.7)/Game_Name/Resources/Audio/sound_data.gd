@tool
extends Resource
class_name SoundData

@export_category("Audio")
## The sound (mp3, wav...).
@export var stream : AudioStream 
## The string used to identify the AudioPlayer. When an AudioPlayer is created, it's name will be that string + the amount of said node that have that sound being played.
## they will have an number to identify (example: audio_name = "MyMusic"; when created -> MyMusic1, MyMusic2...).
@export var audio_name : String
## The intensity of the sound, dB.
@export_range(-80.0, 24.0, 0.1) var volume := 0.0 
## The pitch of the sound.
@export_range(0.01, 100.0, 0.01) var pitch_scale := 1.0
## The bus of which the sound will be played on.
@export_enum("Master", "SFX", "Music") var bus : String
@export_category("Conditions")
## Allow the creation of multiple AudioPlayers with that sound. If set to false (default), will only allow one AudioPlayer of that specific name to be created at a time. 
## If the name is empty, it will ignore this variable.
@export var multiple_instances := false
## The time, in seconds, that the AudioPlayer waits until it starts playing. Defaults at 0, which means it will play instantly after created.
@export_range(0.0, 60.0, 0.01, "hide_control", "or_greater") var time_until_played := 0.0
