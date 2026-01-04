extends Node
var music_player : AudioStreamPlayer

func _ready() -> void:
	music_player = AudioStreamPlayer.new()
	music_player.bus = "Master"
	add_child(music_player)
	
func play_music(stream: AudioStream):
	if music_player.stream == stream:
		return
	music_player.stream = stream
	music_player.play()
	
func stop_music():
	music_player.stop()
