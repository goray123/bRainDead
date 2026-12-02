class_name MovingObstacle
extends AnimatableBody2D
## Stage 6: a striped block on rails that slowly slides up and down.
## Separate from the fixed signs. Blocks rain (layer 1) and pushes the umbrella.

var base_rect: Rect2
var amplitude: float = 105.0
var period: float = 10.0


func setup(rect: Rect2, move_amplitude: float, move_period: float) -> void:
	base_rect = rect
	amplitude = move_amplitude
	period = move_period
	collision_layer = 1
	collision_mask = 2
	sync_to_physics = true
	position = rect.get_center()
	var shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = rect.size
	shape.shape = rectangle
	add_child(shape)
	z_index = -5


func advance(time: float) -> void:
	position.y = base_rect.get_center().y + amplitude * sin(time * TAU / period)
	queue_redraw()


func _draw() -> void:
	var size := base_rect.size
	var half := size * 0.5
	var ink := Color("182d38")
	var stripe := Color("f5ca78")
	# Rails are drawn in world space relative to the moving body.
	var top: float = base_rect.position.y - amplitude - 16.0 - position.y
	var bottom: float = base_rect.end.y + amplitude + 16.0 - position.y
	for rail_x in [-half.x + 16.0, half.x - 16.0]:
		draw_line(Vector2(rail_x, top), Vector2(rail_x, bottom), ink, 5.0)
		draw_circle(Vector2(rail_x, top), 4.0, stripe)
		draw_circle(Vector2(rail_x, bottom), 4.0, stripe)
	draw_rect(Rect2(-half - Vector2(3, 3), size + Vector2(6, 6)), ink)
	draw_rect(Rect2(-half, size), stripe)
	var offset: float = -size.y
	while offset < size.x + size.y:
		var a := Vector2(-half.x + offset, -half.y)
		var pts := PackedVector2Array([a, a + Vector2(13, 0), a + Vector2(13 + size.y, size.y), a + Vector2(size.y, size.y)])
		for i in pts.size():
			pts[i] = pts[i].clamp(-half, half)
		draw_colored_polygon(pts, ink)
		offset += 32.0
	draw_rect(Rect2(-18, -half.y + 6, 36, size.y - 12), ink)
