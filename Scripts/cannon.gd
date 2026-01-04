extends StaticBody2D
@export var fire_rate := 2.0
@export var bullet_scene : PackedScene
@export var bullet_speed := 200
@export var direction : Vector2 = Vector2.LEFT
@export var health: int = 2
@onready var anim = $AnimatedSprite2D

func _ready() -> void:
	$Timer.wait_time = fire_rate
	$Timer.start()
	
func _on_Timer_timeout():
	shoot()
	
func shoot():
	var bullet = bullet_scene.instantiate()
	bullet.global_position = $Marker2D_Shoot.global_position
	bullet.direction = direction
	bullet.speed = bullet_speed
	anim.play("default")
	
	get_tree().current_scene.add_child(bullet)
func take_damage(amount : int):
	health -= amount
	print("Canon touché")
	if health <= 0:
		queue_free()
	
#func _on_hitbox_area_entered(area):
	#print("Collision detecte avec", area.name)
	#if area.is_in_group("player_attack"):
		#queue_free()
