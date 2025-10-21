extends Node2D

class_name Asteroid

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var area_2d: Area2D = $Area2D

@export var outside_spawn_range: float = 20.0
@export var min_speed: float = 200.0
@export var max_speed: float = 500.0

@export var min_scale: float = 2.0
@export var max_scale: float = 6.0

var movement_speed: float
var direction: Vector2

func _ready() -> void:
	sprite_2d.frame = randi() % 2
	
	var viewport_rect = get_viewport_rect()
	
	var spawn_position: Vector2
	
	# Choose a random edge (0=top, 1=right, 2=bottom, 3=left)
	var edge = randi() % 4
	
	match edge:
		0: # Top
			spawn_position = Vector2(
				randf_range(0, viewport_rect.size.x),
				-outside_spawn_range
			)
		1: # Right
			spawn_position = Vector2(
				viewport_rect.size.x + outside_spawn_range,
				randf_range(0, viewport_rect.size.y)
			)
		2: # Bottom
			spawn_position = Vector2(
				randf_range(0, viewport_rect.size.x),
				viewport_rect.size.y + outside_spawn_range
			)
		3: # Left
			spawn_position = Vector2(
				-outside_spawn_range,
				randf_range(0, viewport_rect.size.y)
			)
	
	global_position = spawn_position
	
	# Pick a random point in the viewport and go towards it
	direction = (Vector2(randf_range(0.0, viewport_rect.size.x), randf_range(0.0, viewport_rect.size.y)) - 
		global_position).normalized()
	
	movement_speed = randf_range(min_speed, max_speed)	
	
	var random_scale_factor = randf_range(min_scale, max_scale)
	scale = Vector2(random_scale_factor, random_scale_factor)
	
func _process(delta: float) -> void:
	global_position += direction * movement_speed * delta
