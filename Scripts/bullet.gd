extends Area2D
@export var speed := 300
@export var lifetime : float = 3.0
@export var damage: int = 1


var direction : Vector2 = Vector2.RIGHT

func _ready() -> void:
	await get_tree().create_timer(lifetime).timeout
	queue_free()


func _physics_process(delta: float) -> void:
	global_position += direction * speed * delta
	
	
		
func _on_Bullet_body_entered(body):
	if body.is_in_group("player"):
		var dir = body.global_position - global_position
		body.take_damage(1, dir)
	queue_free()
