extends CharacterBody3D

## Basic third-person walk controller (Phase 1 test).
## Keyboard (PC test) aur touch joystick dono ke liye input ek jagah se aata hai.

const SPEED := 6.0
const GRAVITY := 20.0

@onready var camera: Camera3D = $Camera

func _ready() -> void:
	# Player ka simple visual: ek capsule
	var mesh := MeshInstance3D.new()
	var capsule := CapsuleMesh.new()
	mesh.mesh = capsule
	add_child(mesh)

	var col := CollisionShape3D.new()
	var shape := CapsuleShape3D.new()
	col.shape = shape
	add_child(col)

	_setup_joystick()

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= GRAVITY * delta

	var input := get_input_vector()
	var dir := (transform.basis * Vector3(input.x, 0, input.y)).normalized()

	velocity.x = dir.x * SPEED
	velocity.z = dir.z * SPEED
	move_and_slide()

var _joystick: Control = null

func _setup_joystick() -> void:
	# Joystick UI ek CanvasLayer mein rehta hai taaki 3D camera se alag rahe.
	var layer := CanvasLayer.new()
	add_child(layer)
	_joystick = preload("res://scripts/touch_joystick.gd").new()
	_joystick.anchor_left = 0.0
	_joystick.anchor_top = 1.0
	_joystick.anchor_bottom = 1.0
	_joystick.offset_left = 40
	_joystick.offset_top = -40 - BASE_DIAMETER
	_joystick.offset_right = 40 + BASE_DIAMETER
	_joystick.offset_bottom = -40
	layer.add_child(_joystick)

const BASE_DIAMETER := 180.0

func get_input_vector() -> Vector2:
	# Touch joystick ho to usko use karo, warna keyboard (PC test).
	if _joystick and _joystick.output.length() > 0.05:
		return _joystick.output
	return Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
