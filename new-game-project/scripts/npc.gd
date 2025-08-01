extends Node2D

var char_in_range = false
var dialog
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play('idle')


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if char_in_range:
		if Input.is_action_just_pressed("interact"):
			if not dialog:
				dialog = preload("res://scenes/DialogSystem.tscn").instantiate()
				dialog.global_position = Vector2(0,0)
				add_child(dialog)
		


func _on_player_range_body_entered(body: Node2D) -> void:
	if body.has_method('player'):
		char_in_range = true




func _on_player_range_body_exited(body: Node2D) -> void:
	if dialog:
		dialog.queue_free()
	if body.has_method('player'):
		char_in_range = false
