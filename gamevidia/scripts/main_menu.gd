extends Node2D

@export var debug_play_tutorial := false
var button_type = null
@onready var popup = $credits_window
@onready var bgm: AudioStreamPlayer = $BGM
@onready var click_sfx: AudioStreamPlayer = $ClickSFX

const SAVE_PATH = "user://game_data.cfg"
const TUTORIAL_SCENE = "res://scenes/tutorial_intro.tscn"
const GAME_SCENE = "res://scenes/game.tscn"

func _on_ready() -> void:
	popup.hide()
	bgm.play()
	$transition.show()
	$transition/AnimationPlayer.play("fade_out")

func _on_start_pressed() -> void:
	play_click_sfx()
	button_type = "start"
	bgm.stop()
	$transition.show()
	$transition/transition_timer.start()
	$transition/AnimationPlayer.play("fade_in")

func _on_credits_pressed():
	play_click_sfx()
	button_type = "credits"
	popup.show()

func _on_quit_pressed() -> void:
	play_click_sfx()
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

func play_click_sfx() -> void:
	click_sfx.play()
