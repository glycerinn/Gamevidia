
extends Control

@onready var resume_button = $VBoxContainer/ResumeButton
@onready var main_menu_button = $VBoxContainer/MainMenuButton
@onready var transition = $"../transition"
@onready var animation_player = $"../transition/AnimationPlayer"
@onready var click_sfx: AudioStreamPlayer = $"../../ClickSFX"

@export_file("*.tscn") var main_menu_scene: String

var leaving_game := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	transition.process_mode = Node.PROCESS_MODE_ALWAYS
	animation_player.process_mode = Node.PROCESS_MODE_ALWAYS
	hide()
	resume_button.pressed.connect(resume_game)
	main_menu_button.pressed.connect(go_to_main_menu)
	animation_player.animation_finished.connect(_on_animation_finished)

func open_pause_menu() -> void:
	click_sfx.play()
	show()
	get_tree().paused = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func resume_game() -> void:
	click_sfx.play()
	get_tree().paused = false
	hide()
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func go_to_main_menu() -> void:
	click_sfx.play()
	if leaving_game:
		return

	leaving_game = true
	transition.show()
	animation_player.play("fade_in")

func _on_animation_finished(anim_name: StringName) -> void:
	if anim_name != "fade_in" or not leaving_game:
		return

	get_tree().paused = false
	get_tree().change_scene_to_file(main_menu_scene)
