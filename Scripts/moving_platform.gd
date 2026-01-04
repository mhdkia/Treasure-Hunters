extends AnimatableBody2D


@export var speed: float = 80
var going_to_end := true

var start_pos: Vector2
var end_pos: Vector2

func _ready() -> void:
	start_pos = $PathPoint/StartPoint.global_position
	end_pos = $PathPoint/EndPoint.global_position
	
func _physics_process(delta: float) -> void:
	var target = end_pos if going_to_end else start_pos
	global_position = global_position.move_toward(target, speed * delta)
	
	if global_position.distance_to(target) <= speed * delta:
		going_to_end = !going_to_end
