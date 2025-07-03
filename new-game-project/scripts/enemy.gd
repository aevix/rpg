extends CharacterBody2D

const SPEED = 100
var player_chase = false
var player = null
var health = 100
var player_inattack_range = false
var can_take_damage = true
var damage = 10
var mob_alive = true
var player_alive = true

func _physics_process(delta: float) -> void:
	deal_damage_to_player()
	if health <= 0:
		mob_alive = false
		player_inattack_range = false
		play_death_animation()
	elif player_chase == true and mob_alive:
		position += (player.position - position)/SPEED
		$AnimatedSprite2D.play('walk')
		if (player.position.x - position.x) < 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	else:
		$AnimatedSprite2D.play('idle')
func _on_player_detection_area_body_entered(body: Node2D) -> void:
	player = body
	player_chase = true
	

func enemy():
	pass

func play_death_animation():
	var animate = get_node('AnimatedSprite2D')
	if mob_alive == false:
		animate.play('death')
		
func _on_player_detection_area_body_exited(body: Node2D) -> void:
	player = null
	player_chase = false
	


func _on_enemy_hitbox_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_inattack_range = true


func _on_enemy_hitbox_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_inattack_range = false
		#
func deal_damage_to_player():
	if player_inattack_range:
		if can_take_damage:
			$take_damage_cooldown.start()
			can_take_damage = false
			
			Global.player_health -= damage


func _on_take_damage_cooldown_timeout() -> void:
	can_take_damage = true


func _on_animated_sprite_2d_animation_finished() -> void:
	self.queue_free()
