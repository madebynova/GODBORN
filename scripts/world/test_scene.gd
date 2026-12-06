extends Node2D

const BACKGROUND_COLOR := Color("#1B2438")
const BACKGROUND_SIZE := 10000.0


func _draw() -> void:
	# Draw beyond the camera view so the background fills the screen.
	draw_rect(
		Rect2(
			Vector2(-BACKGROUND_SIZE, -BACKGROUND_SIZE),
			Vector2(BACKGROUND_SIZE * 2.0, BACKGROUND_SIZE * 2.0)
		),
		BACKGROUND_COLOR
	)
