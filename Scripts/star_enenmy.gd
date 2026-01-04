extends CharacterBody2D
#les exports
@export var gravity := 200
@export var speed: float = 200
@export var max_hp: int = 3


@onready var death_sound = $DeathSound
@onready var die_sound = $DieSound
@onready var bump_sound = $BumpSound
# les variables
var hp: int = max_hp

	
var player : CharacterBody2D = null
var direction := -1
var charging := false
var charge_timer := 0.0
var charge_direction := Vector2.ZERO
var left_point : Vector2
var right_point: Vector2
var going_right := true
var player_in_range := false

var target_position: Vector2
@onready var  anim = $AnimatedSprite2D

@onready var sprite = $Sprite2D

func _ready() -> void: 
	anim.play("default")
	target_position = $Marker2D_Right.global_position
	left_point  = $Marker2D_Left.global_position
	right_point = $Marker2D_Right.global_position
	$Healthbar.max_value = max_hp
	$Healthbar.value = hp
	
	
@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:

	if player:
		velocity.x = sign(player.global_position.x - global_position.x) * speed
	else:
		velocity.x = 0
	if player:
		var dir = sign(player.global_position.x - global_position.x)
		velocity.x = dir * speed
	else:
		velocity.x = 0
	#var target = right_point if going_right else left_point
	#
	#@warning_ignore("shadowed_variable")
	#var direction = sign(target.x - global_position.x)
	#
	#
	#
	#velocity.x = direction * speed
	#velocity.y += 800 * delta
	move_and_slide()
	
	
	#if abs(global_position.x - target.x) < 4:
		#going_right = !going_right
	



func _on_head_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		if body.velocity.y > 0:
			take_damage(1)
			bump_sound.play()
			body.bounce_after_stomp()
			
func die():
	death_sound.stop()
	die_sound.play()
	queue_free()


func _on_detect_zone_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = body
		
		


func _on_detect_zone_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = null
		
#func _on_body_entered(body):
	#if body.is_in_group("player"):
		#body.take_damage(global_position)


func _on_body_zone_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = true
		$AttackTimer.start()


func _on_body_zone_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = false
		$AttackTimer.stop()


func _on_attack_timer_timeout() -> void:
	if player_in_range and player:
		var dir = global_position.direction_to(player.global_position)
		player.take_damage(1, dir)
func take_damage(amount):
	hp -= amount
	hp = clamp(hp, 0, max_hp)
	$Healthbar.value = hp 
	death_sound.play()
	
	if hp <= 0:

		die()
