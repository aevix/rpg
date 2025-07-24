extends CharacterBody2D

var enemy_in_range = false
var enemy_attack_cooldown = true
var health = Global.player_health
var player_damage = Global.player_damage
var player_alive = true
@onready var foot_steps: AudioStreamPlayer2D = $FootSteps
var sound_playing = false
@onready var sword_swing: AudioStreamPlayer2D = $SwordSwing
var sword_sound = false
var attack_in_progress = false
@export var inv: Inv
@export var item:InvItem

const SPEED = 100
var current_dir = 'down'
func _ready():
	$AnimatedSprite2D.play("front_idle")
	# This gets the node named ground(you may need to change it if you named your tilemap layer 
	#differently) and its number of used tiles length and width i.e. (l,w)
	var tilemap_rect = get_parent().get_node("Ground").get_used_rect()
	# this gets the size of each tile map to help with the math later
	var tilemap_cell_size = get_parent().get_node("Ground").tile_set.tile_size
	#if you align the ground map to (0,0) to start then camera left and top limit will always be 0
	$Camera2D.limit_left = 0
	$Camera2D.limit_top = 0
	#tilemap_rect.size returns how many tiles used width or height and you multiply by size of 
	#tiles to get last pixle horizontal or vertical distance
	$Camera2D.limit_right = tilemap_rect.size[0] * tilemap_cell_size.x 
	$Camera2D.limit_bottom = tilemap_rect.size[1] * tilemap_cell_size.y

func _physics_process(delta):
	health = Global.player_health
	if not attack_in_progress:
		player_movement(delta)
	if not attack_in_progress:
		attack()
	if health <= 0:
		health = 0
		if player_alive == false:
			print('player is dead!')
		

func player_movement(delta):
	if health <= 0:
		play_animation(5)
	elif Input.is_action_pressed("ui_right") and health > 0:
		$player_hitbox/CollisionShape2D.shape.b = Vector2(11,0)
		current_dir = 'right'
		if not sound_playing:
			sound_playing = true
			foot_steps.play()
		play_animation(1)
		velocity.x = SPEED
		velocity.y = 0
	elif Input.is_action_pressed("ui_left") and health > 0:
		$player_hitbox/CollisionShape2D.shape.b = Vector2(-11,0)
		current_dir = 'left'
		if not sound_playing:
			sound_playing = true
			foot_steps.play()
		play_animation(2)
		velocity.x = -SPEED
		velocity.y = 0
	elif Input.is_action_pressed("ui_down") and health > 0:
		$player_hitbox/CollisionShape2D.shape.b = Vector2(0,11)
		current_dir = 'down'
		if not sound_playing:
			sound_playing = true
			foot_steps.play()
		play_animation(3)
		velocity.x = 0
		velocity.y = SPEED
	elif Input.is_action_pressed("ui_up") and health > 0:
		$player_hitbox/CollisionShape2D.shape.b = Vector2(0,-11)
		current_dir = 'up'
		if not sound_playing:
			sound_playing = true
			foot_steps.play()
		play_animation(4)
		velocity.x = 0
		velocity.y = -SPEED
	else:
		play_animation(0)
		velocity.x = 0
		velocity.y = 0
	if health > 0:
		move_and_slide()

func play_animation(movement):
	var dir = current_dir
	var anim = get_node('AnimatedSprite2D')
	if movement == 5:
		anim.play("death")
		player_alive = false
	elif dir == "right":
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
		enemy_in_range = true

func _on_player_hitbox_body_exited(body: Node2D) -> void:
	if body.has_method('enemy'):
		enemy_in_range = false

func _on_attack_cooldown_timeout() -> void:
	enemy_attack_cooldown = true

func attack():
	var dir = current_dir
	if Input.is_action_just_pressed("attack"):
		attack_in_progress = true
		if enemy_in_range:
			var enemy_health = get_parent().get_node("Enemy").health  
			enemy_health -= player_damage
			get_parent().get_node("Enemy").health = enemy_health
		if dir == "right":
			if sword_sound == false:
				sword_sound = true
				sword_swing.play()
			$AnimatedSprite2D.flip_h = false
			$AnimatedSprite2D.play('side_attack')
			$deal_attack_timer.start()
		if dir == "left":
			if sword_sound == false:
				sword_sound = true
				sword_swing.play()
			$AnimatedSprite2D.flip_h = true
			$AnimatedSprite2D.play('side_attack')
			$deal_attack_timer.start()
		if dir == "down":
			if sword_sound == false:
				sword_sound = true
				sword_swing.play()
			$AnimatedSprite2D.play('front_attack')
			$deal_attack_timer.start()
		if dir == "up":
			if sword_sound == false:
				sword_sound = true
				sword_swing.play()
			$AnimatedSprite2D.play('back_attack')
			$deal_attack_timer.start()


func _on_deal_attack_timer_timeout() -> void:
	$deal_attack_timer.stop()
	attack_in_progress = false
	


func _on_animated_sprite_2d_animation_finished() -> void:
	get_tree().paused = true


func _on_foot_steps_finished() -> void:
	sound_playing = false


func _on_audio_stream_player_2d_finished() -> void:
	sword_sound = false

func collect(item):
	inv.insert(item)
