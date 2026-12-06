extends Node2D

const BACKGROUND_COLOR := Color("#1B2438")
const BACKGROUND_SIZE := 10000.0
const ROOM_OUTLINE_COLOR := Color("#A88D5B")
const ROOM_OUTLINE_WIDTH := 2.0
const ROOM_OUTLINE_POSITION := Vector2(-574.0, -322.0)
const ROOM_OUTLINE_SIZE := Vector2(1148.0, 644.0)


func _draw() -> void:
	# Draw beyond the camera view so the background fills the screen.
	draw_rect(
		Rect2(
			Vector2(-BACKGROUND_SIZE, -BACKGROUND_SIZE),
			Vector2(BACKGROUND_SIZE * 2.0, BACKGROUND_SIZE * 2.0)
		),
		BACKGROUND_COLOR
	)

	# Match the inside edges of the four temporary collision walls.
	draw_rect(
		Rect2(ROOM_OUTLINE_POSITION, ROOM_OUTLINE_SIZE),
		ROOM_OUTLINE_COLOR,
		false,
		ROOM_OUTLINE_WIDTH,
		true
	)
