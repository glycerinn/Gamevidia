extends Node3D

@onready var room = $MORSCOD
@onready var order_panel = $CanvasLayer/PanelContainer

# Called when the node enters the scene tree for the first time.
func _ready():
	var receiver = room.get_node("Node3D6")
	receiver.order_received.connect(order_panel.show_request)
	get_viewport().physics_object_picking = true
	#Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	$transition/AnimationPlayer.play("fade_out")
