extends CharacterBody2D


@export var speed: float = 60.0
@export var max_hp: int = 3

@onready var death_sound = $DeathSound
@onready var die_sound = $DieSound
@onready var bump_sound = $BumpSound
var hp: int = max_hp
var direction := -1

var left_point : Vector2
var right_point: Vector2
var going_right := true

var target_position: Vector2
@onready var  anim = $AnimatedSprite2D

@onready var sprite = $Sprite2D

func _ready() -> void: 
	anim.play("idle")
	target_position = $Marker2D_Right.global_position
	left_point  = $Marker2D_Left.global_position
	right_point = $Marker2D_Right.global_position
	$Healthbar.max_value = max_hp
	$Healthbar.value = hp
	
	
func _physics_process(delta: float) -> void:
	var target = right_point if going_right else left_point
	
	@warning_ignore("shadowed_variable")
	var direction = sign(target.x - global_position.x)
	
	
	
	velocity.x = direction * speed
	velocity.y += 800 * delta
	move_and_slide()
	
	
	if abs(global_position.x - target.x) < 4:
		going_right = !going_right
	if $Sprite2D:
		$Sprite2D.flip_h = not going_right
		

func take_damage(amount):
	hp -= amount
	hp = clamp(hp, 0, max_hp)
	death_sound.play()
	$Healthbar.value = hp 
	
	if hp <= 0:
		die()
	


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
	


func _on_hurt_box_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		var dir = global_position.direction_to(body.global_position)
		body.take_damage(1, dir)
