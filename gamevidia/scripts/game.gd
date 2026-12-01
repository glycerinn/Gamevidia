extends Node3D

@onready var room = $MORSCOD
@onready var order_panel = $CanvasLayer/PanelContainer

@onready var camera_pivot = $player/Camera_pivot

func _on_turn_button_pressed():
	camera_pivot.toggle_camera()

# Called when the node enters the scene tree for the first time.
func _ready():
	$transition.show()
	var receiver = room.get_node("Node3D6")
	receiver.order_received.connect(order_panel.show_request)
	order_panel.request_completed.connect(receiver.finish_request)
	get_viewport().physics_object_picking = true
	$transition/AnimationPlayer.play("fade_out")
