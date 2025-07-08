extends Node2D

@onready var wind_sound: AudioStreamPlayer2D = $WindSound
@onready var wind_sound_timer: Timer = $WindSoundTimer
var wind_sound_playing = false
var wind_timer_running = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.game_first_load_in:
		$Player.position.x = Global.player_start_posx
		$Player.position.y = Global.player_start_posy
	else:
		$Player.position.x = Global.player_exit_cliffside_posx
		$Player.position.y = Global.player_exit_cliffside_posy


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if wind_sound_playing == false and wind_timer_running == false:
		wind_sound_playing = true
		wind_timer_running = true
		wind_sound.play()
	change_scenes()

func change_scenes():
	if Global.transition_scene:
		if Global.current_scene == "world":
			get_tree().change_scene_to_file("res://scenes/cliff_side.tscn")
			Global.finish_change_scenes()


func _on_cliffside_scene_body_entered(body: Node2D) -> void:
	if body.has_method('player'):
		Global.transition_scene = true


func _on_wind_sound_timer_timeout() -> void:
	wind_timer_running = false


func _on_wind_sound_finished() -> void:
	var wait_time = randf_range(0.0, 10.0)
	wind_sound_playing = false
	wind_sound_timer.start(wait_time)
