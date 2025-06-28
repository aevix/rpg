extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	change_scenes()


func _on_cliffside_exit_body_entered(body: Node2D) -> void:
	if body.has_method('player'):
		Global.transition_scene = true
		

func change_scenes():
	if Global.transition_scene:
		if Global.current_scene == "cliff_side":
			get_tree().change_scene_to_file("res://scenes/world.tscn")
			Global.game_first_load_in = false
			Global.finish_change_scenes()
