extends Node2D

# Main scene controller for boids aquarium
# Spawns and manages the flock

@export var boid_count: int = 100
@export var spawn_area_margin: float = 100.0

var boid_scene = preload("res://scenes/boid.tscn")
var screen_size: Vector2

# Color palette for varied boids (aquarium aesthetic)
var boid_colors = [
	Color(0.2, 0.6, 0.9, 1.0),  # Blue
	Color(0.3, 0.8, 0.7, 1.0),  # Cyan
	Color(0.9, 0.6, 0.3, 1.0),  # Orange
	Color(0.8, 0.3, 0.5, 1.0),  # Pink
	Color(0.5, 0.9, 0.4, 1.0),  # Green
	Color(0.7, 0.5, 0.9, 1.0),  # Purple
]

func _ready():
	screen_size = get_viewport_rect().size
	spawn_boids()

func spawn_boids():
	for i in range(boid_count):
		var boid = boid_scene.instantiate()

		# Random position within spawn area
		var spawn_x = randf_range(spawn_area_margin, screen_size.x - spawn_area_margin)
		var spawn_y = randf_range(spawn_area_margin, screen_size.y - spawn_area_margin)
		boid.position = Vector2(spawn_x, spawn_y)

		# Assign a random color from palette
		var color = boid_colors[i % boid_colors.size()]
		boid.get_node("TriangleSprite").color = color

		# Add slight color variation
		boid.get_node("TriangleSprite").color = color.lightened(randf_range(-0.2, 0.2))

		add_child(boid)

func _input(event):
	# Press R to respawn boids
	if event is InputEventKey and event.pressed and event.keycode == KEY_R:
		respawn_boids()

	# Press + to add more boids
	if event is InputEventKey and event.pressed and event.keycode == KEY_EQUAL:
		add_more_boids(10)

	# Press - to remove boids
	if event is InputEventKey and event.pressed and event.keycode == KEY_MINUS:
		remove_boids(10)

func respawn_boids():
	# Clear existing boids
	var boids = get_tree().get_nodes_in_group("boids")
	for boid in boids:
		boid.queue_free()

	# Spawn fresh set
	await get_tree().create_timer(0.1).timeout
	spawn_boids()

func add_more_boids(count: int):
	for i in range(count):
		var boid = boid_scene.instantiate()
		boid.position = Vector2(randf_range(0, screen_size.x), randf_range(0, screen_size.y))

		var color = boid_colors[randi() % boid_colors.size()]
		boid.get_node("TriangleSprite").color = color.lightened(randf_range(-0.2, 0.2))

		add_child(boid)

func remove_boids(count: int):
	var boids = get_tree().get_nodes_in_group("boids")
	var to_remove = min(count, boids.size())

	for i in range(to_remove):
		if boids.size() > 0:
			boids[i].queue_free()
