extends CharacterBody2D

# Boid flocking simulation implementing Craig Reynolds' three rules:
# 1. Separation - avoid crowding neighbors
# 2. Alignment - steer toward average heading of neighbors
# 3. Cohesion - steer toward average position of neighbors
#
# This demonstrates stigmergic coordination - complex emergent behavior
# from simple local rules and environmental awareness.

# Movement parameters
@export var max_speed: float = 200.0
@export var max_force: float = 100.0

# Perception radii
@export var separation_radius: float = 50.0
@export var alignment_radius: float = 100.0
@export var cohesion_radius: float = 100.0

# Behavior weights
@export var separation_weight: float = 1.5
@export var alignment_weight: float = 1.0
@export var cohesion_weight: float = 1.0

# Boundary behavior
@export var boundary_margin: float = 100.0
@export var boundary_force: float = 150.0

# Trail settings
@export var trail_length: int = 20
@export var trail_enabled: bool = true

var acceleration: Vector2 = Vector2.ZERO
var screen_size: Vector2
var trail_points: Array = []
var trail_line: Line2D

func _ready():
	screen_size = get_viewport_rect().size
	# Random initial velocity
	var angle = randf() * TAU
	velocity = Vector2(cos(angle), sin(angle)) * max_speed * 0.5

	# Setup trail if it exists
	trail_line = get_node_or_null("Trail")
	if trail_line and trail_enabled:
		trail_line.width = 2
		trail_line.default_color = Color(1, 1, 1, 0.3)

func _physics_process(delta: float):
	# Get all other boids in the scene
	var boids = get_tree().get_nodes_in_group("boids")

	# Apply flocking behaviors
	acceleration = Vector2.ZERO
	acceleration += separate(boids) * separation_weight
	acceleration += align(boids) * alignment_weight
	acceleration += cohere(boids) * cohesion_weight
	acceleration += avoid_edges()

	# Update velocity and position
	velocity += acceleration * delta
	velocity = velocity.limit_length(max_speed)

	# Move the boid
	move_and_slide()

	# Rotate sprite to face direction of movement
	if velocity.length() > 0:
		rotation = velocity.angle()

	# Update trail
	update_trail()

	# Wrap around screen edges (fallback if avoid_edges fails)
	wrap_around()

# Separation: steer to avoid crowding local flockmates
func separate(boids: Array) -> Vector2:
	var steer = Vector2.ZERO
	var count = 0

	for other in boids:
		if other == self:
			continue

		var distance = position.distance_to(other.position)
		if distance > 0 and distance < separation_radius:
			# Calculate vector pointing away from neighbor
			var diff = position - other.position
			diff = diff.normalized() / distance  # Weight by distance
			steer += diff
			count += 1

	if count > 0:
		steer /= count
		if steer.length() > 0:
			steer = steer.normalized() * max_speed
			steer -= velocity
			steer = steer.limit_length(max_force)

	return steer

# Alignment: steer towards the average heading of local flockmates
func align(boids: Array) -> Vector2:
	var avg_velocity = Vector2.ZERO
	var count = 0

	for other in boids:
		if other == self:
			continue

		var distance = position.distance_to(other.position)
		if distance > 0 and distance < alignment_radius:
			avg_velocity += other.velocity
			count += 1

	if count > 0:
		avg_velocity /= count
		avg_velocity = avg_velocity.normalized() * max_speed
		var steer = avg_velocity - velocity
		steer = steer.limit_length(max_force)
		return steer

	return Vector2.ZERO

# Cohesion: steer to move toward the average position of local flockmates
func cohere(boids: Array) -> Vector2:
	var center_of_mass = Vector2.ZERO
	var count = 0

	for other in boids:
		if other == self:
			continue

		var distance = position.distance_to(other.position)
		if distance > 0 and distance < cohesion_radius:
			center_of_mass += other.position
			count += 1

	if count > 0:
		center_of_mass /= count
		return seek(center_of_mass)

	return Vector2.ZERO

# Seek a target position
func seek(target: Vector2) -> Vector2:
	var desired = target - position
	desired = desired.normalized() * max_speed
	var steer = desired - velocity
	steer = steer.limit_length(max_force)
	return steer

# Avoid screen edges with a soft boundary
func avoid_edges() -> Vector2:
	var steer = Vector2.ZERO

	# Left edge
	if position.x < boundary_margin:
		steer.x += boundary_force
	# Right edge
	if position.x > screen_size.x - boundary_margin:
		steer.x -= boundary_force
	# Top edge
	if position.y < boundary_margin:
		steer.y += boundary_force
	# Bottom edge
	if position.y > screen_size.y - boundary_margin:
		steer.y -= boundary_force

	return steer

# Wrap around screen edges (fallback)
func wrap_around():
	if position.x < 0:
		position.x = screen_size.x
	elif position.x > screen_size.x:
		position.x = 0

	if position.y < 0:
		position.y = screen_size.y
	elif position.y > screen_size.y:
		position.y = 0

# Update the motion trail
func update_trail():
	if not trail_line or not trail_enabled:
		return

	# Add current position to trail
	trail_points.append(position)

	# Limit trail length
	if trail_points.size() > trail_length:
		trail_points.pop_front()

	# Convert global positions to local coordinates for Line2D
	var local_points = PackedVector2Array()
	for point in trail_points:
		local_points.append(point - position)

	trail_line.points = local_points
