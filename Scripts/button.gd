extends Area2D

@onready var anim = $AnimatedSprite2D

signal button_pressed
var player_inside := false
var activated := false

func  _ready() -> void:
	anim.play("idle")
	




func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_inside = true
		$KeyboardLettersAndSymbols.visible = true



func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_inside = false
		$KeyboardLettersAndSymbols.visible = false
		

func _process(delta: float) -> void:
	if activated:
		return
	if player_inside and Input.is_action_just_pressed("interact"):
		activated = true
		
		emit_signal("button_pressed")
		anim.play("action")
		
		anim.play("stop")
		
		
		
