extends Node3D

@onready var room = $MORSCOD
@onready var clock = $MORSCOD/Node3D5
@onready var order_panel = $CanvasLayer/OrderPanel

@onready var food_manager = $FoodManager
var day_ending := false
@onready var camera_pivot = $player/Camera_pivot
@onready var bgm: AudioStreamPlayer = $BGM
@onready var click_sfx: AudioStreamPlayer = $ClickSFX

func _on_turn_button_pressed():
	click_sfx.play()
	camera_pivot.toggle_camera()

# Called when the node enters the scene tree for the first time.
func _ready():
	$CanvasLayer/transition.show()
	bgm.play()
	clock.day_over.connect(_on_day_over)
	food_manager.day_ready_to_finish.connect(finish_day)
	clock.start_day()
	get_viewport().physics_object_picking = true
	$CanvasLayer/transition/AnimationPlayer.play("fade_out")

func _on_day_over():
	if day_ending:
		return
	day_ending = true
	bgm.stop()
	food_manager.end_day()

func finish_day():
	Dialogic.start("DayOver")
	await Dialogic.timeline_ended
	$CanvasLayer/transition.show()
	$CanvasLayer/transition/transition_timer.start()
	$CanvasLayer/transition/AnimationPlayer.play("fade_in")

func _on_transition_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/finish_evaluation.tscn")
