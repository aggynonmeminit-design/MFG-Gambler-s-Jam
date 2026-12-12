extends Resource
class_name Playlist

@export_category("Audio")
## The AudioPlayerHandler's playlist_to_stream_player() function will ignore the "time_until_played" variable, but you can set a time for a break between sounds.
@export_range(0.0, 60.0, 0.01, "hide_control", "or_greater") var sound_break := 0.0
## A dictionary that can have multiple SoundDatas. When used, starts a list of sounds, one after another. For it to work, call AudioPlayerHandler.playlist_to_stream_player().
@export var playlist : Dictionary[String, SoundData]
## If this playlist will play again after all the sounds have been played.
@export var loop := false
