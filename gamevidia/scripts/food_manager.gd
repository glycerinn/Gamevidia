extends Node

@export var receiver: Node3D
@export var request_panel: PanelContainer
@export var clock: Node3D

@export var end_delay := 3.0

var day_ending := false
var finish_delay := 3.0

var drop_spot: Area3D
var current_order_requirements: Dictionary = {}
var order_active := false
var morse_input_started := false

var correct_orders := 0
var wrong_orders := 0
var finishing_day := false

signal day_ready_to_finish

func _ready() -> void:
	correct_orders = 0
	wrong_orders = 0
	finishing_day = false
	add_to_group("food_manager")
	drop_spot = get_tree().get_first_node_in_group("food_drop_spot")

	if receiver == null:
		push_error("Receiver is not assigned!")
		return
	if request_panel == null:
		push_error("Request Panel is not assigned!")
		return
	
	if clock == null:
		push_error("Clock is not assigned!")
		return
	clock.day_over.connect(_on_day_over)
	receiver.order_received.connect(_on_order_received)
	request_panel.request_completed.connect(_on_morse_submitted)

func _on_order_received(order_id: String, message: String, requirements: Dictionary) -> void:
	print("FoodManager received order!")
	print("ID: ", order_id)
	print("Message: ", message)
	print("Requirements: ", requirements)

	current_order_requirements = requirements
	order_active = true
	morse_input_started = false

	request_panel.show_request(order_id, message)

func start_morse_input() -> void:
	if not order_active or morse_input_started:
		return
	if not is_instance_valid(drop_spot) or not drop_spot.has_food():
		print("Place food on the chute first!")
		return
	if Dialogic.current_timeline != null:
		return
	morse_input_started = true
	request_panel.start_morse_input()

func check_food(food: food_characteristics, requirements: Dictionary) -> bool:
	if food == null:
		print("No food data found!")
		return false

	print("Checking food: ", food.item_name)

	for property in requirements:
		var required_value = requirements[property]
		var actual_value = food.get(property)

		print("Checking property: ", property)
		print("Required: ", required_value)
		print("Actual: ", actual_value)

		if actual_value is Array:
			if not actual_value.has(required_value):
				print("FAILED: ", property)
				return false
		elif actual_value != required_value:
			print("FAILED: ", property)
			return false

	print("All food requirements matched!")
	return true

func _on_morse_submitted(is_id_correct: bool) -> void:
	if not order_active:
		return

	var food_correct := false

	if is_instance_valid(drop_spot):
		print("Food on chute: ", drop_spot.current_food_data)
		if drop_spot.current_food_data != null:
			food_correct = check_food(drop_spot.current_food_data, current_order_requirements)
	else:
		print("ERROR: Drop spot is invalid!")

	print("ID correct: ", is_id_correct)
	print("Food correct: ", food_correct)

	if is_id_correct and food_correct:
		correct_orders += 1
		print("ORDER CORRECT!")
		Dialogic.start("Right Request")
	else:
		wrong_orders += 1
		print("ORDER INCORRECT!")

		if not is_id_correct:
			Dialogic.start("Wrong ID")
		elif not food_correct:
			Dialogic.start("Wrong ID")

	print("Correct orders: ", correct_orders, " | Wrong orders: ", wrong_orders)

	if is_instance_valid(drop_spot):
		drop_spot.submit_food()

	order_active = false
	morse_input_started = false
	current_order_requirements.clear()

	if day_ending:
		finish_day()
	else:
		receiver.finish_request()

func _on_day_over() -> void:
	if day_ending:
		return
	day_ending = true
	receiver.stop_receiving()
	print("Day is over!")
	if not order_active:
		finish_day()
	else:
		print("Waiting for the final order to be completed...")

func end_day() -> void:
	if day_ending:
		return
	day_ending = true
	receiver.stop_receiving()
	if not order_active:
		finish_day()
	else:
		print("Waiting for the final order...")

func finish_day() -> void:
	if finishing_day:
		return

	finishing_day = true
	GameProgress.save_day_results(correct_orders, wrong_orders)
	if correct_orders > wrong_orders:
		GameProgress.day_passed()
	else:
		GameProgress.day_failed()
	await get_tree().create_timer(finish_delay).timeout
	day_ready_to_finish.emit()

func start_morse_guide():
	pass
