extends Node2D

const GROUND_RECT := Rect2(Vector2(-570.0, -318.0), Vector2(1140.0, 636.0))
const GRASS_BASE_COLOR := Color("#59744B")
const GRASS_PATCH_COLOR := Color("#496340")
const GRASS_HIGHLIGHT_COLOR := Color("#82945A")

const TILE_HALF_WIDTH := 40.0
const TILE_HALF_HEIGHT := 20.0
const TILE_GROUT_COLOR := Color("#575B50")
const STONE_TILE_COLORS: Array[Color] = [
	Color("#A69B83"),
	Color("#B3A58B"),
	Color("#988F7B"),
	Color("#BBAE93")
]

const ROCK_COLOR := Color("#77786F")
const ROCK_HIGHLIGHT_COLOR := Color("#A19B87")
const ROCK_OUTLINE_COLOR := Color("#555A52")

const COLUMN_COLOR := Color("#C8B99A")
const COLUMN_SHADE_COLOR := Color("#978B74")
const BRONZE_COLOR := Color("#A88D5B")

const GRASS_PATCH_CENTERS: Array[Vector2] = [
	Vector2(-495, -270),
	Vector2(495, -270),
	Vector2(-500, 0),
	Vector2(500, -10),
	Vector2(-485, 270),
	Vector2(485, 270),
	Vector2(-300, -280),
	Vector2(320, 280)
]


func _draw() -> void:
	draw_rect(GROUND_RECT, GRASS_BASE_COLOR)
	_draw_grass_patches()
	_draw_isometric_courtyard()
	_draw_rocks()
	_draw_shrine_ruin()


func _draw_grass_patches() -> void:
	for center in GRASS_PATCH_CENTERS:
		draw_circle(center, 22.0, GRASS_PATCH_COLOR)
		draw_colored_polygon(
			PackedVector2Array([
				center + Vector2(-15, 5),
				center + Vector2(-9, -11),
				center + Vector2(-4, 7)
			]),
			GRASS_HIGHLIGHT_COLOR
		)
		draw_colored_polygon(
			PackedVector2Array([
				center + Vector2(-3, 7),
				center + Vector2(5, -14),
				center + Vector2(7, 8)
			]),
			GRASS_HIGHLIGHT_COLOR
		)
		draw_colored_polygon(
			PackedVector2Array([
				center + Vector2(6, 8),
				center + Vector2(14, -8),
				center + Vector2(16, 10)
			]),
			GRASS_HIGHLIGHT_COLOR
		)


func _draw_isometric_courtyard() -> void:
	for row in range(-4, 5):
		for column in range(-6, 7):
			var tile_center := Vector2(
				(column - row) * TILE_HALF_WIDTH,
				(column + row) * TILE_HALF_HEIGHT
			)
			var color_index: int = abs(column * 3 + row * 5 + 64) % STONE_TILE_COLORS.size()
			var tile_points := PackedVector2Array([
				tile_center + Vector2(0, -TILE_HALF_HEIGHT),
				tile_center + Vector2(TILE_HALF_WIDTH, 0),
				tile_center + Vector2(0, TILE_HALF_HEIGHT),
				tile_center + Vector2(-TILE_HALF_WIDTH, 0)
			])

			draw_colored_polygon(tile_points, STONE_TILE_COLORS[color_index])
			tile_points.append(tile_points[0])
			draw_polyline(tile_points, TILE_GROUT_COLOR, 1.0)


func _draw_rocks() -> void:
	_draw_rock(Vector2(-470, -155), 18.0)
	_draw_rock(Vector2(470, -150), 21.0)
	_draw_rock(Vector2(-465, 165), 20.0)
	_draw_rock(Vector2(460, 175), 18.0)
	_draw_rock(Vector2(0, 275), 17.0)


func _draw_rock(center: Vector2, size: float) -> void:
	var rock_points := PackedVector2Array([
		center + Vector2(-size, -size * 0.1),
		center + Vector2(-size * 0.55, -size * 0.75),
		center + Vector2(size * 0.2, -size),
		center + Vector2(size, -size * 0.25),
		center + Vector2(size * 0.75, size * 0.55),
		center + Vector2(-size * 0.4, size * 0.8)
	])
	draw_colored_polygon(rock_points, ROCK_COLOR)
	rock_points.append(rock_points[0])
	draw_polyline(rock_points, ROCK_OUTLINE_COLOR, 1.5)
	draw_line(
		center + Vector2(-size * 0.45, -size * 0.55),
		center + Vector2(size * 0.15, -size * 0.7),
		ROCK_HIGHLIGHT_COLOR,
		2.0
	)


func _draw_shrine_ruin() -> void:
	_draw_diamond(Vector2(0, -232), 125.0, 22.0, COLUMN_SHADE_COLOR)
	_draw_diamond(Vector2(0, -234), 110.0, 20.0, COLUMN_COLOR)

	# Stack the entablature as an architrave, frieze, and projecting cornice.
	_draw_stone_prism(
		Vector2(0, -278), 232.0, 18.0, 6.0,
		COLUMN_COLOR, COLUMN_COLOR, COLUMN_SHADE_COLOR
	)
	_draw_stone_prism(
		Vector2(0, -284), 220.0, 16.0, 7.0,
		COLUMN_SHADE_COLOR, COLUMN_COLOR, COLUMN_SHADE_COLOR
	)
	for x in range(-90, 91, 18):
		draw_line(Vector2(x, -282), Vector2(x, -277), BRONZE_COLOR, 1.5)
	_draw_stone_prism(
		Vector2(0, -291), 244.0, 22.0, 5.0,
		COLUMN_COLOR, COLUMN_COLOR, COLUMN_SHADE_COLOR
	)

	_draw_broken_pediment()
	_draw_column(Vector2(-76, -238), 26.0)
	_draw_column(Vector2(0, -238), 26.0)
	_draw_column(Vector2(76, -238), 26.0)


func _draw_diamond(
	center: Vector2,
	half_width: float,
	half_height: float,
	color: Color
) -> void:
	_draw_stone_prism(
		center + Vector2(0, 7),
		half_width * 2.0,
		half_height * 2.0,
		7.0,
		color,
		COLUMN_COLOR,
		COLUMN_SHADE_COLOR
	)


func _draw_stone_prism(
	base_center: Vector2,
	width: float,
	depth: float,
	height: float,
	top_color: Color,
	left_color: Color,
	right_color: Color
) -> void:
	var top_center := base_center - Vector2(0, height)
	var back := top_center + Vector2(0, -depth / 2.0)
	var right := top_center + Vector2(width / 2.0, 0)
	var front := top_center + Vector2(0, depth / 2.0)
	var left := top_center + Vector2(-width / 2.0, 0)
	var front_bottom := front + Vector2(0, height)
	var left_bottom := left + Vector2(0, height)
	var right_bottom := right + Vector2(0, height)

	draw_colored_polygon(
		PackedVector2Array([left, front, front_bottom, left_bottom]),
		left_color
	)
	draw_colored_polygon(
		PackedVector2Array([right, front, front_bottom, right_bottom]),
		right_color
	)
	var top_points := PackedVector2Array([back, right, front, left])
	draw_colored_polygon(top_points, top_color)
	top_points.append(back)
	draw_polyline(top_points, COLUMN_SHADE_COLOR, 1.0)
	draw_line(back, left, COLUMN_COLOR, 1.0)
	draw_line(back, right, COLUMN_COLOR, 1.0)


func _draw_tapered_block(
	base_center: Vector2,
	bottom_width: float,
	top_width: float,
	depth: float,
	height: float,
	left_color: Color,
	right_color: Color
) -> void:
	var top_center := base_center - Vector2(0, height)
	var bottom_left := base_center + Vector2(-bottom_width / 2.0, 0)
	var bottom_front := base_center + Vector2(0, depth / 2.0)
	var bottom_right := base_center + Vector2(bottom_width / 2.0, 0)
	var top_left := top_center + Vector2(-top_width / 2.0, 0)
	var top_front := top_center + Vector2(0, depth / 2.0)
	var top_right := top_center + Vector2(top_width / 2.0, 0)

	draw_colored_polygon(
		PackedVector2Array([bottom_left, bottom_front, top_front, top_left]),
		left_color
	)
	draw_colored_polygon(
		PackedVector2Array([bottom_right, bottom_front, top_front, top_right]),
		right_color
	)
	draw_colored_polygon(
		PackedVector2Array([
			top_center + Vector2(0, -depth / 2.0),
			top_right,
			top_front,
			top_left
		]),
		COLUMN_COLOR
	)


func _draw_column(base: Vector2, shaft_height: float) -> void:
	# Doric-inspired layered plinth, tapered fluted shaft, echinus, and abacus.
	_draw_stone_prism(
		base, 32.0, 20.0, 4.0,
		COLUMN_SHADE_COLOR, COLUMN_COLOR, COLUMN_SHADE_COLOR
	)
	var upper_base := base - Vector2(0, 4)
	_draw_stone_prism(
		upper_base, 27.0, 16.0, 4.0,
		COLUMN_COLOR, COLUMN_COLOR, COLUMN_SHADE_COLOR
	)

	var shaft_base := base - Vector2(0, 8)
	_draw_tapered_block(
		shaft_base, 20.0, 16.0, 12.0, shaft_height,
		COLUMN_COLOR, COLUMN_SHADE_COLOR
	)
	_draw_column_fluting(shaft_base, shaft_height, 20.0, 16.0)

	var shaft_top := shaft_base - Vector2(0, shaft_height)
	_draw_tapered_block(
		shaft_top, 16.0, 25.0, 14.0, 5.0,
		COLUMN_COLOR, COLUMN_SHADE_COLOR
	)
	var capital_top := shaft_top - Vector2(0, 5)
	_draw_stone_prism(
		capital_top, 31.0, 18.0, 4.0,
		COLUMN_COLOR, COLUMN_COLOR, COLUMN_SHADE_COLOR
	)


func _draw_column_fluting(
	shaft_base: Vector2,
	height: float,
	bottom_width: float,
	top_width: float
) -> void:
	var shaft_top := shaft_base - Vector2(0, height)
	for flute_index in range(5):
		var horizontal_ratio: float = (float(flute_index) - 2.0) / 2.0
		var bottom_x := shaft_base.x + horizontal_ratio * bottom_width * 0.35
		var top_x := shaft_top.x + horizontal_ratio * top_width * 0.35
		var flute_color := COLUMN_SHADE_COLOR
		if flute_index % 2 == 1:
			flute_color = COLUMN_COLOR
		draw_line(
			Vector2(bottom_x, shaft_base.y - 1.0),
			Vector2(top_x, shaft_top.y + 1.0),
			flute_color,
			1.0
		)


func _draw_broken_pediment() -> void:
	var left_infill := PackedVector2Array([
		Vector2(-106, -290),
		Vector2(-26, -307),
		Vector2(-34, -290)
	])
	var right_infill := PackedVector2Array([
		Vector2(106, -290),
		Vector2(26, -307),
		Vector2(34, -290)
	])
	draw_colored_polygon(left_infill, COLUMN_SHADE_COLOR)
	draw_colored_polygon(right_infill, COLUMN_SHADE_COLOR)

	var left_beam := PackedVector2Array([
		Vector2(-118, -291),
		Vector2(-22, -311),
		Vector2(-16, -306),
		Vector2(-25, -302),
		Vector2(-18, -297),
		Vector2(-114, -282)
	])
	var right_beam := PackedVector2Array([
		Vector2(118, -291),
		Vector2(22, -311),
		Vector2(16, -306),
		Vector2(25, -302),
		Vector2(18, -297),
		Vector2(114, -282)
	])
	_draw_broken_beam(left_beam)
	_draw_broken_beam(right_beam)


func _draw_broken_beam(points: PackedVector2Array) -> void:
	var shadow_points := PackedVector2Array()
	for point in points:
		shadow_points.append(point + Vector2(6, 4))
	draw_colored_polygon(shadow_points, COLUMN_SHADE_COLOR)
	draw_colored_polygon(points, COLUMN_COLOR)

	var outline_points := PackedVector2Array(points)
	outline_points.append(points[0])
	draw_polyline(outline_points, BRONZE_COLOR, 1.5)
