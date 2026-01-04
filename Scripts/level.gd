extends Node2D

@export var level_music: AudioStream

func _ready() -> void:
	MusicManager.play_music(level_music)
	GameManager.has_key = false
	Ui._on_game()
