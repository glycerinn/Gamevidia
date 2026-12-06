extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$transition/AnimationPlayer.play("fade_out")
	#Dialogic.timeline_ended.connect(on_tutorial_finished, CONNECT_ONE_SHOT)
	Dialogic.start("intro")

func on_tutorial_finished():
	$transition.show()
	$transition/transition_timer.start()
	$transition/AnimationPlayer.play("fade_in")
	
func _on_transition_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")
	
