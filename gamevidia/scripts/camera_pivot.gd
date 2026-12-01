
extends Node3D

@export var rotation_degree := 90.0
@export var rotation_duration := 0.7

var original_rotation: float
var is_turned := false
var is_turning := false

func _ready():
	original_rotation = rotation.y

func toggle_camera():
	if is_turning:
		return

	is_turning = true
	is_turned = !is_turned

	var target_rotation = original_rotation
	if is_turned:
		target_rotation += deg_to_rad(rotation_degree)

	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, "rotation:y", target_rotation, rotation_duration)

	await tween.finished
	is_turning = false
