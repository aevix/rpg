extends Node

var player_current_attack = false

var current_scene = "world"
var transition_scene = false

var player_exit_cliffside_posx = 16
var player_exit_cliffside_posy = 544

var player_start_posx = 248
var player_start_posy = 128

var game_first_load_in = true
var player_health = 300
var player_max_health = player_health
var player_damage = 10


func finish_change_scenes():
	print(player_health)
	if transition_scene:
		if current_scene == 'world':
			current_scene = 'cliff_side'
		else:
			current_scene = 'world'
		transition_scene = false
	print(current_scene)
