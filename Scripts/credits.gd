extends Control


func _on_backbutton_pressed() -> void:
	$AudioStreamPlayer.play()
	get_tree().change_scene_to_file("res://Scene/Gui/option.tscn")
