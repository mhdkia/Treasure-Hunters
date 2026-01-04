extends Area2D
@export var key_scene : PackedScene

var is_open: bool = false
var player_near = false
func _ready() -> void:
	pass
	
@warning_ignore("unused_parameter")
func  _process(delta: float) -> void:
	if player_near and Input.is_action_just_pressed("interact") and not is_open:
		open_chest(get_node("/root/Player"))
	

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not is_open:
		$KeyboardLettersAndSymbols.visible = true
		
		player_near = true
		
@warning_ignore("unused_parameter")
func open_chest(player):
	is_open = true
	$Sprite2D.texture = preload("res://Treasure Hunters/Palm Tree Island/Sprites/Objects/Chest/Chest Open 07.png")
	if key_scene != null:
		var key = key_scene.instantiate()
		key.global_position = global_position + Vector2(0, -16)
		
		get_tree().current_scene.add_child(key)
		print("coffre ouvert")


@warning_ignore("unused_parameter")
func _on_body_exited(body: Node2D) -> void:
	player_near = false
	$KeyboardLettersAndSymbols.visible = false
