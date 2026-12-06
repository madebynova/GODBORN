extends Node2D

const BACKGROUND_COLOR := Color("#1B2438")
const PLAYER_MARKER_COLOR := Color("#FFD166")
const PLAYER_MARKER_OUTLINE_COLOR := Color("#FFF3CC")
const BACKGROUND_SIZE := 10000.0
const PLAYER_MARKER_RADIUS := 18.0


func _draw() -> void:
	# Draw beyond the camera view so the background fills the screen.
	draw_rect(
		Rect2(
			Vector2(-BACKGROUND_SIZE, -BACKGROUND_SIZE),
			Vector2(BACKGROUND_SIZE * 2.0, BACKGROUND_SIZE * 2.0)
		),
		BACKGROUND_COLOR
	)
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
