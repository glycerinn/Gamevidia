extends Node2D
var button_type = null
@onready var popup = $credits_window

func _on_ready() -> void:
	popup.hide()

func _on_start_pressed() -> void:
	button_type = "start"
	$transition.show()
	$transition/transition_timer.start()
	$transition/AnimationPlayer.play("fade_in")

func _on_credits_pressed():
	button_type = "credits"
	popup.show()

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_transition_timer_timeout():
	if button_type == "start":
		get_tree().change_scene_to_file("res://scenes/tutorial_intro.tscn")
