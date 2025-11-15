# Boids Aquarium

An interactive demonstration of emergent flocking behavior using Craig Reynolds' Boids algorithm, implemented in Godot 4.x.

## What are Boids?

Boids is an artificial life program that simulates the flocking behavior of birds (or fish, in this aquarium context). Despite complex-looking swarm behavior, each boid follows only three simple rules:

1. **Separation**: Avoid crowding neighbors (short range repulsion)
2. **Alignment**: Steer towards the average heading of neighbors
3. **Cohesion**: Steer towards the average position of neighbors

This demonstrates **stigmergic coordination** - complex emergent behavior arising from simple local rules and environmental awareness. No central controller coordinates the flock; order emerges from local interactions.

## Controls

- **R** - Respawn all boids with random positions
- **+** - Add 10 more boids to the simulation
- **-** - Remove 10 boids from the simulation

## Features

- 100 boids with realistic flocking behavior
- Motion trails showing recent paths
- Color variation for visual interest
- Soft boundaries that keep boids on screen
- Performance-optimized for WebGL export

## Running the Project

### In Godot Editor
1. Open the project in Godot 4.x
2. Press F5 to run

### As WebGL Export
1. Export the project for HTML5/WebGL
2. Serve the exported files with a web server
3. Open in a browser to see the aquarium

## Architecture

```
/scenes/
  main.tscn - Main scene with spawner and UI
  boid.tscn - Individual boid scene
/scripts/
  main.gd - Spawns and manages boids
  boid.gd - Implements the three flocking rules
```

## Parameters (Tunable in Editor)

Each boid has several exported parameters you can tune:

- `max_speed`: Maximum movement speed
- `max_force`: Maximum steering force
- `separation_radius`: How far to look for crowding
- `alignment_radius`: How far to look for heading alignment
- `cohesion_radius`: How far to look for group center
- `separation_weight`: Priority of avoiding crowding
- `alignment_weight`: Priority of matching heading
- `cohesion_weight`: Priority of staying with group

## Philosophy

This project demonstrates buildtall.systems principles:

- **Stigmergy**: Coordination through environmental traces (position/velocity)
- **Emergence**: Complex behavior from simple rules
- **Decentralization**: No central controller, only local interactions
- **Autonomy**: Each boid acts independently based on local information

## References

- Reynolds, C. W. (1987). Flocks, herds and schools: A distributed behavioral model. *SIGGRAPH '87*
- https://www.red3d.com/cwr/boids/
