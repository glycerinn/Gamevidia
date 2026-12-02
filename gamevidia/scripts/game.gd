extends Node3D

@onready var room = $MORSCOD
@onready var clock = $MORSCOD/Node3D5
@onready var order_panel = $CanvasLayer/OrderPanel

@onready var camera_pivot = $player/Camera_pivot

func _on_turn_button_pressed():
	camera_pivot.toggle_camera()

# Called when the node enters the scene tree for the first time.
func _ready():
	$CanvasLayer/transition.show()
	clock.day_over.connect(_on_day_over)
	clock.start_day()
	var receiver = room.get_node("Node3D6")
	receiver.order_received.connect(order_panel.show_request)
	order_panel.request_completed.connect(receiver.finish_request)
	get_viewport().physics_object_picking = true
	$CanvasLayer/transition/AnimationPlayer.play("fade_out")

func _on_day_over():
	Dialogic.start("DayOver")
	await Dialogic.timeline_ended
	$CanvasLayer/transition.show()
	$CanvasLayer/transition/transition_timer.start()
	$CanvasLayer/transition/AnimationPlayer.play("fade_in")

func _on_transition_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/finish_evaluation.tscn")
