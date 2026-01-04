extends CanvasLayer

@export var next_scene:PackedScene 

@onready var panel = $Panel


func _ready() -> void:
	hide_victory()
	
func show_victory():
	#next_scene = p_next_scene
	panel.visible = true
	get_tree().paused = true
	print("Show victory ui")
func hide_victory():
	panel.visible = false
	get_tree().paused = false
	

func _on_button_pressed() -> void:
	
	
	get_tree().paused = false
	panel.visible = false
	GameManager.reset_game()
	get_tree().change_scene_to_packed(next_scene)
	


func _on_button_2_pressed() -> void:
	get_tree().paused = false
	panel.visible = false
	get_tree().quit()
