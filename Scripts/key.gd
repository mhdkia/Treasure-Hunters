extends Area2D

@export var jump_height: float = 40.0
@export var jump_time: float = 0.4

@onready var anim = $AnimatedSprite2D




func _ready() -> void:
	jump_up()
	anim.play("default")
	



func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		var player = $AudioStreamPlayer
		remove_child(player)
		
		get_tree().current_scene.add_child(player)
		player.play()
		player.finished.connect(player.queue_free)
		
		
		body.add_key()
		queue_free()
		print("cle recupere")

func jump_up():
	var tween = create_tween()
	
	tween.tween_property(self, "position:y", position.y - jump_height, jump_time / 2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "position:y", position.y, jump_time / 2).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
