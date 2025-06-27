extends CharacterBody2D

const SPEED = 60
var player_chase = false
var player = null
var health = 100
var player_inattack_range = false
var can_take_damage = true

func _physics_process(delta: float) -> void:
	deal_with_damage()
	if player_chase == true:
		position += (player.position -  position)/SPEED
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


func _on_player_detection_area_body_exited(body: Node2D) -> void:
	player = null
	player_chase = false
	


func _on_enemy_hitbox_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		player_inattack_range = true


func _on_enemy_hitbox_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		player_inattack_range = false
		
func deal_with_damage():
	if player_inattack_range and Global.player_current_attack:
		if can_take_damage:
			$take_damage_cooldown.start()
			can_take_damage = false
			
			health -= 20
			print("slime health: " + str(health))
			if health <= 0:
				self.queue_free()


func _on_take_damage_cooldown_timeout() -> void:
	can_take_damage = true
