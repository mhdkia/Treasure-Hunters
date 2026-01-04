extends Area2D

@export var damage: int = 1
@export var knockback_force: float = 1.0




func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		var dir = body.global_position - global_position
		body.take_damage(damage, dir)
