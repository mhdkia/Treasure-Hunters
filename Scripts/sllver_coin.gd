extends Area2D

@export var amount : int = 1
@onready var anim = $AnimatedSprite2D




func _ready() -> void:

	anim.play("run")
	

func _on_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("player"):
		var player = $Silver_sound
		remove_child(player)
		
		get_tree().current_scene.add_child(player)
		player.play()
		player.finished.connect(player.queue_free)
		body.add_coins(amount)
		queue_free()
