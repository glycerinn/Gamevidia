extends Node3D

signal order_received(order_id: String, request: String)

@export var available_foods: Array[food_characteristics] = []

@onready var notif = $Notification/NotificationSprite
@onready var notification = $Notification

var request_active := false

var alphabet = [
	"A", "B", "C", "D", "E", "F", "G",
	"H", "I", "J", "K", "L", "M", "N",
	"O", "P", "Q", "R", "S", "T", "U",
	"V", "W", "X", "Y", "Z"
]

func _ready() -> void:
	hide_notification()
	show_notification_after_delay()

func accept_request() -> void:
	print("Accept request called!")

	if request_active or not notif.visible:
		print("Cannot accept request!")
		return

	request_active = true
	hide_notification()

	if not generate_order():
		request_active = false
		show_notification_after_delay()

func generate_order() -> bool:
	print("Generating order...")

	var valid_foods: Array[food_characteristics] = []

	for food in available_foods:
		if food != null and not food.absolute_descriptor.is_empty():
			valid_foods.append(food)

	if valid_foods.is_empty():
		push_warning("No valid food resources assigned to Receiver!")
		return false

	var food = valid_foods.pick_random()
	var order_id = alphabet.pick_random()
	var descriptor = food.absolute_descriptor.pick_random()

	print("New order: ", order_id, " | ", descriptor)
	order_received.emit(order_id, descriptor)

	return true

func show_notification_after_delay() -> void:
	await get_tree().create_timer(randf_range(2.0, 3.0)).timeout

	if not request_active:
		show_notification()

func show_notification() -> void:
	notif.show()
	notification.input_ray_pickable = true

func hide_notification() -> void:
	notif.hide()
	notification.input_ray_pickable = false

func finish_request() -> void:
	if not request_active:
		return

	request_active = false
	print("Request completed! Waiting for next notification.")

	show_notification_after_delay()
