extends CharacterBody2D

const PLAYER_MARKER_COLOR := Color("#FFD166")
const PLAYER_MARKER_OUTLINE_COLOR := Color("#FFF3CC")
const PLAYER_MARKER_RADIUS := 18.0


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
