extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	$transition/AnimationPlayer.play("fade_out")
