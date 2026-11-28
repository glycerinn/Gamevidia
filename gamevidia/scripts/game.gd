extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready():
	get_viewport().physics_object_picking = true
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	$transition/AnimationPlayer.play("fade_out")
