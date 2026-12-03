extends Node2D

@export var debug_play_tutorial := false
var button_type = null
@onready var popup = $credits_window

const SAVE_PATH = "user://game_data.cfg"
const TUTORIAL_SCENE = "res://scenes/tutorial_intro.tscn"
const GAME_SCENE = "res://scenes/game.tscn"

func _on_ready() -> void:
	popup.hide()
	$transition.show()
	$transition/AnimationPlayer.play("fade_out")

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
		var config = ConfigFile.new()
		config.load(SAVE_PATH)
		var has_played = config.get_value("progress", "has_played", false)

		if debug_play_tutorial or not has_played:
			config.set_value("progress", "has_played", true)
			config.save(SAVE_PATH)
			get_tree().change_scene_to_file(TUTORIAL_SCENE)
		else:
			get_tree().change_scene_to_file(GAME_SCENE)
