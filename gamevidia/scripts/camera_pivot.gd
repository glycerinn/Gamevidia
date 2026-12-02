
extends Node3D

@export var right_view_target: Marker3D
@export var rotation_duration := 0.8
@export var normal_fov := 75.0
@export var zoom_fov := 45.0

@export var zoom_camera_position := Vector3.ZERO
@export var zoom_camera_rotation := Vector3.ZERO

@onready var camera: Camera3D = $Camera3D

var saved_pivot_position: Vector3
var saved_pivot_rotation: Vector3
var saved_camera_position: Vector3
var saved_camera_rotation: Vector3
var original_fov: float

var is_turned := false
var is_turning := false

func _ready():
	original_fov = camera.fov

func toggle_camera():
	if is_turning or not is_instance_valid(right_view_target):
		return

	is_turning = true

	camera.set_look_enabled(false)
	var target_position: Vector3
	var target_rotation: Vector3
	var target_camera_position: Vector3
	var target_camera_rotation: Vector3
	var target_fov: float

	if not is_turned:
		saved_pivot_position = global_position
		saved_pivot_rotation = global_rotation
		saved_camera_position = camera.position
		saved_camera_rotation = camera.rotation

		target_position = right_view_target.global_position
		target_rotation = right_view_target.global_rotation
		target_camera_rotation = zoom_camera_rotation * (PI / 180.0)
		target_camera_position = zoom_camera_position
		target_fov = zoom_fov

	else:
		target_position = saved_pivot_position
		target_rotation = saved_pivot_rotation
		target_camera_position = saved_camera_position
		target_camera_rotation = saved_camera_rotation
		target_fov = original_fov

	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.set_parallel(true)

	tween.tween_property(self, "global_position", target_position, rotation_duration)
	tween.tween_property(self, "global_rotation", target_rotation, rotation_duration)
	tween.tween_property(camera, "rotation", target_camera_rotation, rotation_duration)
	tween.tween_property(camera, "fov", target_fov, rotation_duration)

	await tween.finished

	is_turned = !is_turned

	if not is_turned:
		camera.set_look_enabled(true)

	is_turning = false
