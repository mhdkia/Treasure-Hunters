extends Node2D



func _ready() -> void:
	get_tree().paused = false
	GameManager.has_key = false
	GameManager.emit_signal("keys_changed", false)
