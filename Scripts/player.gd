extends CharacterBody2D
@export var speed := 200
@export var jump_force := 400
@export var gravity := 900
@export var max_hp: int = 5


#variable de la vie
var hp: int = max_hp
var hit_flash_time := 0.15
var hit_timer := 0.0
# variables des sauts
var fancing_right = true
var max_jumps = 2
var jump_left = 2
# variables des pieces
var coins: int = 0
#variable de l'attaque
var is_attacking := false
var attack_time = 5
# variable de la porte
var keys : int = 0
var player_near = false

var can_open_door = false
var door_ref = null
# variable du knockback
var is_knockback := false
var knockack_time := 0.2
var knockback_timer := 0.0

var pause = false


@onready var move_speed := 160
@onready var sprite = $AnimatedSprite2D
@onready var attack_area =  $AttackZone
@onready var attack_timer = Timer.new()
@onready var jump_sound = $JumpSound
@onready var die_sound = $Die_Sound
@onready var hurt_sound = $HurtSound
func _ready() -> void:
	$AnimatedSprite2D.animation_finished.connect(_on_animation_finished)
	attack_area.monitoring = false
	attack_area.add_to_group("player_attack")
	attack_timer.one_shot = true
	add_child(attack_timer)
	attack_timer.timeout.connect(_on_attack_timeout)
	$HealthBar.max_value = max_hp
	$HealthBar.value = hp


func _physics_process(delta):

	if is_attacking:
		return
	if not is_on_floor():
		$AnimatedSprite2D.play("jump")
	elif abs(velocity.x ) > 0:
		$AnimatedSprite2D.play("run")
	else:
		$AnimatedSprite2D.play("idle")
	
	
	
	#gravité
	if not is_on_floor():
		velocity.y += gravity * delta 
	if is_on_floor():
		jump_left = max_jumps
	
	
	
	if is_knockback:
		knockback_timer -= delta
		if knockback_timer <= 0.0:
			is_knockback = false
		move_and_slide()
		return
		
	
	
	
	
	
	
	


	if Input.is_action_just_pressed("saut") and jump_left > 0:
		jump_sound.play()
		velocity.y = -jump_force
		jump_left -= 1
		
	if velocity.x > 0:
		fancing_right = true
		attack_area.scale.x = 1
		sprite.flip_h = false
	elif velocity.x < 0:
		fancing_right = false
		attack_area.scale.x = -1
		sprite.flip_h = true
	
	if Input.is_action_just_pressed("interact"):
		
		if can_open_door and door_ref != null:
			if door_ref.is_open:
				door_ref.finish_level()
			else:
				if GameManager.has_key:
					door_ref.open_door()
		
		
	
	if Input.is_action_pressed("pause"):
		Ui.pause_menu()
	



	
	if Input.is_action_just_pressed("attack"):
		
		attack()
		
	#deplacement horizontal 
	var direction = 0.0
	
	if Input.is_action_pressed("gauche"):
		direction -= 1
	
	if Input.is_action_pressed("droite"):
		direction += 1
	if hit_timer > 0:
		hit_timer -= delta
		if hit_timer <= 0:
			$AnimatedSprite2D.modulate = Color.WHITE
	
	
	velocity.x = direction * speed
	update_animation()
	move_and_slide()
	
	
func attack():
	if is_attacking:
		return
	
	is_attacking = true
	attack_area.monitoring = true

	await get_tree().create_timer(0.2).timeout
	attack_area.monitoring = false
	is_attacking = false
	attack_timer.start(attack_time)
	print("Attaque")

func _on_animation_finished(anim_name):
	if anim_name == "attack":
		is_attacking = false
		
	
func update_animation():
	if Input.get_axis("gauche", "droite") != 0:
		sprite.play("run")
	else:
		sprite.play("idle")
	if is_attacking:
		if sprite.animation != "attack":
			sprite.play("attack")
		return
	elif not is_on_floor():
		if jump_left == max_jumps - 1:
			sprite.play("jump")
		else:
			sprite.play("jump")

func _on_attack_timeout():
	is_attacking = false

func add_coins(amount: int):
	GameManager.add_score(amount)
	
	



func add_key():
	GameManager.add_keys()
	


func update_key_hud():
	if keys > 0:
		$"../UI/KeyHUD/KeyIcon".visible = true
	else:
		$"../UI/KeyHUD/KeyIcon".visible = false


func bounce_after_stomp():
	velocity.y = -400

func take_damage(amount, knockback_dir := Vector2.ZERO):

	hp -= amount
	hp = clamp(hp, 0, max_hp)
	$HealthBar.value = hp 
	$AnimatedSprite2D.modulate = Color(1, 0.3, 0.3)
	hit_timer = hit_flash_time
	hurt_sound.play()
	if knockback_dir != Vector2.ZERO:
		apply_knockback(knockback_dir)

	
	if hp <= 0:
		die()
		
func die():
	die_sound.play()
	get_tree().paused = true
	
	Ui.show_game_over()
	hurt_sound.stop()
	
	queue_free()

func apply_knockback(direction: Vector2):
	is_knockback = true
	knockback_timer = knockack_time
	var kb_force = 420
	var up_force = -500
	velocity = direction.normalized() * kb_force
	velocity.y = up_force
