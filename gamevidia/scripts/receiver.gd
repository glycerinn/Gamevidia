extends Node3D

signal order_received(order_id: String, request: String)

@onready var notif = $Notification/NotificationSprite
@onready var notification = $Notification
var request_active := false

var orders = [
	{"id": "A", "request": "Apple"},
	{"id": "B", "request": "Bread"},
	{"id": "C", "request": "Cheese"},
	{"id": "D", "request": "Pizza"},
	{"id": "E", "request": "Burger"}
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
		if not request_active and not notif.visible:
			show_notification()

func accept_request():
	if request_active:
		return
	request_active = true
	hide_notification()
	generate_order()

func show_notification():
	notif.show()
	notification.input_ray_pickable = true

func hide_notification():
	notif.hide()
	notification.input_ray_pickable = false
	
func finish_request():
	if not request_active:
		return
	request_active = false
	print("Request completed! Waiting for next notification.")
