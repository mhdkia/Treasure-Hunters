extends CanvasLayer

@export var next_level : PackedScene

@onready var score_label = $CoinLabel
@onready var key_icon = $KeyHUD/KeyIcon


func _ready() -> void:
	GameManager.score_changed.connect(update_score)
	GameManager.keys_changed.connect(update_keys)
	update_score(GameManager.score)
	update_keys(GameManager.has_key)
	
	
	
func update_score(amount):
	score_label.text = "Coins : " + str(amount)
func update_keys(value):
	key_icon.visible = value

	

func _on_gui():
	$CoinLabel.visible = false

	
func _on_game():
	$CoinLabel.visible = true
	

func pause_menu():
	get_tree().paused = true
	$Panel.visible = true


	

func show_game_over():
	$GameOverUi.visible = true
func normal():
	get_tree().paused = false
	$Panel.visible = false
	

func _on_menu_pressed() -> void:
	get_tree().paused = false
	$Panel.visible = false
	get_tree().change_scene_to_file("res://Scene/Gui/menu.tscn")


func _on_resume_pressed() -> void:
	get_tree().paused = false
	$Panel.visible = false


func _on_quitter_pressed() -> void:
	get_tree().quit()
