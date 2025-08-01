extends Node2D

var state = "item" # item or no item
var in_range = false
var item_dropped = false
var player_in_area =  false
var player = null

@export var chest_item: InvItem



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if state == "item":
		$AnimatedSprite2D.play("Closed")
		if Input.is_action_pressed("interact") and in_range:
			state = "no item"
			$AnimatedSprite2D.play("Open")
			drop_item()
	elif state == "no item" and item_dropped:
		$AnimatedSprite2D.play("Opened")
		


func _on_animated_sprite_2d_animation_finished() -> void:
	item_dropped = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method('player'):
		in_range = true
		player = body


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.has_method('player'):
		in_range = false
		player = null

func drop_item():
	var item = load("res://scenes/{item}.tscn".format({"item": chest_item.name}))
	var item_instance = item.instantiate()
	item_instance.global_position = $WhereItemWillFall.global_position
	get_parent().add_child(item_instance)
	player.collect(chest_item)
