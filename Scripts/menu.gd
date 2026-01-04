extends Control

@export var bg_music : AudioStream


func _ready() -> void:
	MusicManager.play_music(bg_music)
	Ui._on_gui()


func _on_play_pressed() -> void:
	$AudioStreamPlayer.play()
	get_tree().change_scene_to_file("res://Scene/Gui/loading_screen.tscn")
	



func _on_quit_pressed() -> void:
	$AudioStreamPlayer.play()
	get_tree().quit()


func _on_option_pressed() -> void:
	$AudioStreamPlayer.play()
	get_tree().change_scene_to_file("res://Scene/Gui/option.tscn")
