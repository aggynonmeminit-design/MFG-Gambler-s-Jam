extends Node
class_name AudioPlayerHandler

const default_volume := 0.0
const default_pitch_scale := 1.0
const default_bus_channel := "Master"

#==========================================================================================================================================#

func playlist_to_stream_player(target: Node, playlist : Playlist) -> void:
	if target.get_node_or_null("PlaylistPlayer"): return
	
	var sound_order := playlist.playlist.keys()
	
	while playlist.loop:
		for i in sound_order:
			var playlist_player := sound_data_to_stream_player(playlist.playlist[i])
			playlist_player.name = "PlaylistPlayer"
			target.add_child(playlist_player)
			await playlist_player.finished
			await Global.time(playlist.sound_break)



## Para funcionar, precisa do grupo global "AudioPlayerGroup".
func sound_data_to_stream_player(audio: SoundData) -> AudioPlayer:
	var audio_stream_player = AudioPlayer.new()
	var nodes_in_audio_group := get_tree().get_nodes_in_group("AudioPlayerGroup")
	var audios_with_equal_name := 1
	
	for i in nodes_in_audio_group:
		if i is AudioPlayer and i.name == audio.audio_name + str(audios_with_equal_name):
			audios_with_equal_name += 1
	
	audio_stream_player.name = audio.audio_name + str(audios_with_equal_name)
	
	audio_stream_player.stream = audio.stream
	audio_stream_player.volume_db = audio.volume
	audio_stream_player.pitch_scale = audio.pitch_scale
	audio_stream_player.bus = audio.bus
	audio_stream_player.time_until_played = audio.time_until_played
	audio_stream_player.audio_name = audio.audio_name
	audio_stream_player.add_to_group("AudioPlayerGroup")
	
	return audio_stream_player



func handle_stream_creation(target : Node, audio : SoundData) -> void:
	for i in target.get_children():
		if i is AudioPlayer and i.audio_name == audio.audio_name and !audio.multiple_instances: return 
			
	
	var stream_player := sound_data_to_stream_player(audio)
	target.add_child(stream_player)
