extends Node2D

class_name Player

@onready var area_2d: Area2D = $Area2D

signal died

var visited_positions: Array[Vector2] = []
var rotations: Array[float] = []

@export var record_position_interval: float = 0.01
var record_position_timer: float = record_position_interval

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)

func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	
	var rotate_angle = global_position.angle_to_point(mouse_pos)
	if (mouse_pos - global_position).length() >= 10.0 * delta:
		rotation = lerp_angle(rotation, rotate_angle + deg_to_rad(90.0), 10.0 * delta)
	
	global_position = mouse_pos
	
	record_position_timer -= delta
	
	if record_position_timer <= 0.0:
		record_position_timer = record_position_interval
		visited_positions.append(global_position)
		rotations.append(rotation)

func _on_area_2d_area_entered(area: Area2D) -> void:
	var area_parent = area.get_parent()
	if area_parent is Asteroid || area_parent is EvilPlayer:
		died.emit()
