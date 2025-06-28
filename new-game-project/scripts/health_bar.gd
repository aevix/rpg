extends Node2D

var health

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health = get_parent().health
	if get_parent().has_method('player'):
		$ProgressBar.max_value = Global.player_max_health
	else:
		$ProgressBar.max_value = health


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	health = get_parent().health
	$ProgressBar.value = health
