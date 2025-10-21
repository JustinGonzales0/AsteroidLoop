extends Node2D

class_name Game

@onready var spawn_asteroid_timer: Timer = $SpawnAsteroidTimer
@onready var player: Player = $Player
@onready var time_label: Label = $"Time Label"

@export var asteroid_packed_scene: PackedScene
@export var evil_player_scene: PackedScene

var current_time: float = 0.0

@export var asteroid_speed_increase_factor := 1.0
var current_asteroid_speed_increase := 0.0

var asteroid_spawn_count = 1.0
@export var asteroid_spawn_count_increase_factor = 0.03

func _process(delta: float) -> void:
	current_time += delta
	time_label.text = "TIME: " + str("%.2f" % current_time)

func spawn_asteroid():
	var new_asteroid = asteroid_packed_scene.instantiate() as Asteroid
	
	add_child(new_asteroid)
	
	new_asteroid.movement_speed += current_asteroid_speed_increase

func _on_spawn_asteroid_timer_timeout() -> void:
	
	for i in range(0, floor(asteroid_spawn_count)):
		spawn_asteroid()
	
	current_asteroid_speed_increase += asteroid_speed_increase_factor
	
	asteroid_spawn_count += asteroid_spawn_count_increase_factor

func _on_spawn_evil_player_timer_timeout() -> void:
	var new_evil_player = evil_player_scene.instantiate() as EvilPlayer
	new_evil_player.player = player
	add_child(new_evil_player)
	#new_evil_player.global_position = get_viewport_rect().get_center()

func _on_player_died() -> void:
	print("you died!")
	print("time: " + str("%.2f" % current_time))
	get_tree().reload_current_scene()
