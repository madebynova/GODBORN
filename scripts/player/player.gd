extends CharacterBody2D

const PLAYER_MARKER_COLOR := Color("#FFD166")
const PLAYER_MARKER_OUTLINE_COLOR := Color("#FFF3CC")
const PLAYER_MARKER_RADIUS := 18.0

# Movement speed is measured in pixels per second and can be adjusted in the Inspector.
@export var movement_speed: float = 250.0

# Draw the placeholder visual; the child CollisionShape2D defines its physics shape.
func _draw() -> void:
	draw_circle(Vector2.ZERO, PLAYER_MARKER_RADIUS, PLAYER_MARKER_COLOR)
	draw_arc(
		Vector2.ZERO,
		PLAYER_MARKER_RADIUS,
		0.0,
		TAU,
		48,
		PLAYER_MARKER_OUTLINE_COLOR,
		3.0
	)


func _physics_process(_delta: float) -> void:
	# Input.get_vector normalizes diagonals so they are not faster than straight movement.
	var movement_direction: Vector2 = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)
	velocity = movement_direction * movement_speed

	# CharacterBody2D handles collision response when moving.
	move_and_slide()
