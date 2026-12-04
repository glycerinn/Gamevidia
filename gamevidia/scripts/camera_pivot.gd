
extends Node3D

@export var right_view_target: Marker3D
@export var rotation_duration := 0.8
@export var normal_fov := 75.0
@export var zoom_fov := 45.0
@export var normal_hand_position := Vector3(0.35, -0.3, -0.6)
@export var zoom_hand_position := Vector3(0.35, -0.3, -0.6)
@onready var hand_anchor: Node3D = $Camera3D/HandAnchor

@export var zoom_camera_position := Vector3.ZERO
@export var zoom_camera_rotation := Vector3.ZERO

@onready var camera: Camera3D = $Camera3D

var saved_pivot_position: Vector3
var saved_pivot_rotation: Vector3
var saved_camera_position: Vector3
var saved_camera_rotation: Vector3
var original_fov: float
var target_hand_position: Vector3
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
		target_hand_position = zoom_hand_position

	else:
		target_position = saved_pivot_position
		target_rotation = saved_pivot_rotation
		target_camera_position = saved_camera_position
		target_camera_rotation = saved_camera_rotation
		target_fov = original_fov
		target_hand_position = normal_hand_position

	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.set_parallel(true)

	tween.tween_property(self, "global_position", target_position, rotation_duration)
	tween.tween_property(self, "global_rotation", target_rotation, rotation_duration)
	tween.tween_property(camera, "rotation", target_camera_rotation, rotation_duration)
	tween.tween_property(camera, "fov", target_fov, rotation_duration)
	tween.tween_property(hand_anchor, "position", target_hand_position, rotation_duration)
	await tween.finished
	is_turned = !is_turned
	if is_turned:
		camera.set_shelf_mode(true)
	is_turning = false

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_T:
			toggle_camera()

func update_hand_position():
	var t = inverse_lerp(normal_fov, zoom_fov, camera.fov)
	hand_anchor.position = normal_hand_position.lerp(zoom_hand_position, t)
