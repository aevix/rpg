extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fallfromchest()

func fallfromchest():
	$AnimationPlayer.play("apple_drop")
	await get_tree().create_timer(1).timeout
	$AnimationPlayer.play("fadeout")
	await get_tree().create_timer(0.3).timeout
	queue_free()
	
