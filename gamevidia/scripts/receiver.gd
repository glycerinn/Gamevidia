extends Node3D

signal order_received(order_id: int, request: String)

@onready var notif = $Notification/NotificationSprite
@onready var notification = $Notification

var orders = [
	{"id": 1024, "request": "Deliver a package"},
	{"id": 2058, "request": "Deliver a document"},
	{"id": 3091, "request": "Deliver a supply box"}
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Notification clicked!")
	hide_notification()
	receive_message()

func generate_order():
	var order = orders.pick_random()
	print("Generated order: ", order)
	order_received.emit(order.id, order.request)

func receive_message():
	while true:
		await get_tree().create_timer(randf_range(2.0, 4.0)).timeout
		if not notif.visible:
			show_notification()

func show_notification():
	notif.show()
	notification.input_ray_pickable = true

func hide_notification():
	notif.hide()
	notification.input_ray_pickable = false
