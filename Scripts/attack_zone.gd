extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.take_damage(1)
		
		print("attack reussi")
	if body.is_in_group("traps"):
		body.take_damage(1)


 
