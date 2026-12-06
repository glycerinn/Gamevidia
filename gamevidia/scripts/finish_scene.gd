extends Node2D

@export var new_day_button: Button

@onready var click_sfx: AudioStreamPlayer = $ClickSFX
var button_type = null

func _ready() -> void:
	$transition.show()
	$transition/AnimationPlayer.play("fade_out")
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	if GameProgress.last_day_passed:
		new_day_button.text = "Next Day"
	else:
		new_day_button.text = "Retry"

func _on_main_menu_pressed() -> void:
	click_sfx.play()
	button_type = "main"
	$transition.show()
	$transition/transition_timer.start()
	$transition/AnimationPlayer.play("fade_in")

func _on_new_day_pressed() -> void:
	click_sfx.play()
	button_type = "new_day"
	$transition.show()
	$transition/transition_timer.start()
	$transition/AnimationPlayer.play("fade_in")

func _on_transition_timer_timeout() -> void:
	if button_type == "main":
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	elif button_type == "new_day":
		get_tree().change_scene_to_file("res://scenes/game.tscn")
