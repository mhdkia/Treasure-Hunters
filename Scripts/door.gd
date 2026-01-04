extends Area2D
@export var door_open = false
@export var suivant = PackedScene
var is_open = false


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		$Label.visible = true
		$KeyboardLettersAndSymbols.visible = true
		
		body.can_open_door = true
		body.door_ref = self
	if is_open:
		$Label.visible = false

func open_door():
	$"../Sprite2D".texture = preload("res://Treasure Hunters/Pirate Ship/Sprites/Decorations/Door/Closing/01.png")
	print("porte ouverte")
	is_open = true
	GameManager.use_key()
	if is_open:
		$Label.visible = false
	$DoorOpen.visible = true
	
	


func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		body.can_open_door = false
		$KeyboardLettersAndSymbols.visible = false
		$Label.visible = false
		body.door_ref = null
	if is_open:
		$Label.visible = false
func finish_level():
	print("niveau terminé")
	get_tree().paused = true
	$"../../VictoryUI/Panel".visible = true

	
	

	
