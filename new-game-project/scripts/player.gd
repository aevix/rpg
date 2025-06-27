extends CharacterBody2D

var enemy_in_range = false
var enemy_attack_cooldown = true
var health = 300
var player_alive = true

var attack_in_progress = false

const SPEED = 100
var current_dir = 'down'
func _ready():
	$AnimatedSprite2D.play("front_idle")

func _physics_process(delta):
	player_movement(delta)
	attack()
	enemy_attack()
	if health <= 0:
		player_alive = false
		health = 0
		print('player has been killed!')
		self.queue_free()

func player_movement(delta):
	if Input.is_action_pressed("ui_right"):
		current_dir = 'right'
		play_animation(1)
		velocity.x = SPEED
		velocity.y = 0
	elif Input.is_action_pressed("ui_left"):
		current_dir = 'left'
		play_animation(2)
		velocity.x = -SPEED
		velocity.y = 0
	elif Input.is_action_pressed("ui_down"):
		current_dir = 'down'
		play_animation(3)
		velocity.x = 0
		velocity.y = SPEED
	elif Input.is_action_pressed("ui_up"):
		current_dir = 'up'
		play_animation(4)
		velocity.x = 0
		velocity.y = -SPEED
	else:
		play_animation(0)
		velocity.x = 0
		velocity.y = 0
	move_and_slide()

func play_animation(movement):
	var dir = current_dir
	var anim = $AnimatedSprite2D
	if dir == "right":
		anim.flip_h = false
		if movement == 1:
			anim.play("side_walk")
		elif movement == 0:
			if not attack_in_progress:
				anim.play("side_idle")
	if dir == "left":
		anim.flip_h = true
		if movement == 2:
			anim.play("side_walk")
		elif movement == 0:
			if not attack_in_progress:
				anim.play("side_idle")
	if dir == "down":
		anim.flip_h = false
		if movement == 3:
			anim.play("front_walk")
		elif movement == 0:
			if not attack_in_progress:
				anim.play("front_idle")
	if dir == "up":
		anim.flip_h = false
		if movement == 4:
			anim.play("back_walk")
		elif movement == 0:
			if not attack_in_progress:
				anim.play("back_idle")

func player():
	pass

func _on_player_hitbox_body_entered(body: Node2D) -> void:
	if body.has_method('enemy'):
		print('player took damage')
		enemy_in_range = true


func _on_player_hitbox_body_exited(body: Node2D) -> void:
	if body.has_method('enemy'):
		enemy_in_range = false
		

func enemy_attack():
	if enemy_attack_cooldown and enemy_in_range:
		health -= 20
		enemy_attack_cooldown = false
		$attack_cooldown.start()
		print(health)


func _on_attack_cooldown_timeout() -> void:
	enemy_attack_cooldown = true

func attack():
	var dir = current_dir
	if Input.is_action_just_pressed("attack"):
		Global.player_current_attack = true
		attack_in_progress = true
		if dir == "right":
			$AnimatedSprite2D.flip_h = false
			$AnimatedSprite2D.play('side_attack')
			$deal_attack_timer.start()
		if dir == "left":
			$AnimatedSprite2D.flip_h = true
			$AnimatedSprite2D.play('side_attack')
			$deal_attack_timer.start()
		if dir == "down":
			$AnimatedSprite2D.play('front_attack')
			$deal_attack_timer.start()
		if dir == "up":
			$AnimatedSprite2D.play('back_attack')
			$deal_attack_timer.start()


func _on_deal_attack_timer_timeout() -> void:
	$deal_attack_timer.stop()
	Global.player_current_attack = false
	attack_in_progress = false
	
