extends Node

@export var receiver: Node3D
@export var request_panel: PanelContainer

var drop_spot: Area3D
var requested_descriptor := ""

var order_active := false
var morse_input_started := false

func _ready() -> void:
	add_to_group("food_manager")

	drop_spot = get_tree().get_first_node_in_group("food_drop_spot")

	print("Receiver reference: ", receiver)
	print("Request panel reference: ", request_panel)

	if receiver == null:
		push_error("Receiver is not assigned!")
		return

	if request_panel == null:
		push_error("Request Panel is not assigned!")
		return

	receiver.order_received.connect(_on_order_received)
	request_panel.request_completed.connect(_on_morse_submitted)

func _on_order_received(order_id: String, descriptor: String) -> void:
	print("FoodManager received order!")
	print("ID: ", order_id)
	print("Descriptor: ", descriptor)

	requested_descriptor = descriptor
	order_active = true
	morse_input_started = false

	request_panel.show_request(order_id, descriptor)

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

func _on_morse_submitted(is_id_correct: bool) -> void:
	if not order_active:
		return
	var food_correct := false
	if is_instance_valid(drop_spot) and drop_spot.current_food_data != null:
		food_correct = drop_spot.current_food_data.absolute_descriptor.has(requested_descriptor)
	if is_id_correct and food_correct:
		print("ORDER CORRECT!")
	else:
		print("ORDER INCORRECT!")
		if not food_correct:
			print("Wrong food descriptor!")
		if not is_id_correct:
			print("Wrong Morse ID!")
	if is_instance_valid(drop_spot):
		drop_spot.submit_food()
	order_active = false
	morse_input_started = false
	requested_descriptor = ""
	receiver.finish_request()
