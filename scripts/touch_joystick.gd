extends Control

## On-screen joystick for touch devices. Read `output` (Vector2, -1..1) from other scripts.

const BASE_RADIUS := 90.0
const KNOB_RADIUS := 40.0

var output := Vector2.ZERO
var _touch_index := -1
var _knob_offset := Vector2.ZERO

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	custom_minimum_size = Vector2(BASE_RADIUS * 2, BASE_RADIUS * 2)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and _touch_index == -1:
			_touch_index = event.index
			_update_from(event.position)
		elif not event.pressed and event.index == _touch_index:
			_release()
	elif event is InputEventScreenDrag and event.index == _touch_index:
		_update_from(event.position)

func _update_from(local_pos: Vector2) -> void:
	var center := size / 2.0
	var offset := local_pos - center
	if offset.length() > BASE_RADIUS:
		offset = offset.normalized() * BASE_RADIUS
	_knob_offset = offset
	output = offset / BASE_RADIUS
	queue_redraw()

func _release() -> void:
	_touch_index = -1
	_knob_offset = Vector2.ZERO
	output = Vector2.ZERO
	queue_redraw()

func _draw() -> void:
	var center := size / 2.0
	draw_circle(center, BASE_RADIUS, Color(1, 1, 1, 0.2))
	draw_circle(center + _knob_offset, KNOB_RADIUS, Color(1, 1, 1, 0.5))
