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

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= GRAVITY * delta

	var input := get_input_vector()
	var dir := (transform.basis * Vector3(input.x, 0, input.y)).normalized()

	velocity.x = dir.x * SPEED
	velocity.z = dir.z * SPEED
	move_and_slide()

func get_input_vector() -> Vector2:
	# Keyboard fallback (PC test). Touch joystick baad mein add hoga.
	return Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
