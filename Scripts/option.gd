extends Control


func _on_back_button_pressed() -> void:
	$AudioStreamPlayer.play()
	get_tree().change_scene_to_file("res://Scene/Gui/menu.tscn")


func _on_credits_pressed() -> void:
	$AudioStreamPlayer.play()
	get_tree().change_scene_to_file("res://Scene/Gui/credits.tscn")
