extends Control

@export var retry_scene : PackedScene
@export var menu_scene : PackedScene

@onready var panel = $"."


func _on_button_pressed() -> void:
	get_tree().paused = false
	panel.visible = false
	get_tree().quit()
	#get_tree().change_scene_to_packed(menu_scene)


func _on_button_2_pressed() -> void:
	GameManager.reset_game()
	get_tree().paused = false
	panel.visible = false
	get_tree().reload_current_scene()
	#get_tree().change_scene_to_packed(retry_scene)
