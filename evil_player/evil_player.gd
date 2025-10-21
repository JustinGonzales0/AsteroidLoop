extends Node2D

class_name EvilPlayer

@export var player: Player

@export var move_interval: float = 0.01
var move_timer: float = move_interval

var current_position_index = 0

func _ready() -> void:
	if !check_player_stuff():
		return
	
	global_position = player.visited_positions[0]

func _process(delta: float) -> void:
	if !check_player_stuff():
		return
	
	move_timer -= delta
	if move_timer <= 0.0:
		move_timer = move_interval
		
		global_position = player.visited_positions[current_position_index]
		rotation = player.rotations[current_position_index]
		current_position_index += 1

func check_player_stuff() -> bool:
	if player == null:
		return false
	
	if current_position_index >= player.visited_positions.size():
		return false
		
	return true
