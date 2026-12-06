extends Node3D

signal order_received(order_id: String, message: String, requirements: Dictionary)

@export var available_foods: Array[food_characteristics] = []

@onready var notif = $Notification/NotificationSprite
@onready var notification = $Notification

var current_order_requirements: Dictionary = {}
var is_audio_playing := false
var day_ending := false
var request_active := false
@onready var morse_audio: AudioStreamPlayer = $Notification/AudioStreamPlayer

@export var morse_letter_audio: Array[AudioStream] = []

var morse_dictionary = {
	"A": ".-", "B": "-...", "C": "-.-.", "D": "-..",
	"E": ".", "F": "..-.", "G": "--.", "H": "....",
	"I": "..", "J": ".---", "K": "-.-", "L": ".-..",
	"M": "--", "N": "-.", "O": "---", "P": ".--.",
	"Q": "--.-", "R": ".-.", "S": "...", "T": "-",
	"U": "..-", "V": "...-", "W": ".--", "X": "-..-",
	"Y": "-.--", "Z": "--.."
}

var alphabet = [
	"A", "B", "C", "D", "E", "F", "G",
	"H", "I", "J", "K", "L", "M", "N",
	"O", "P", "Q", "R", "S", "T", "U",
	"V", "W", "X", "Y", "Z"
]

func _ready() -> void:
	hide_notification()
	show_notification_after_delay()

func generate_order() -> bool:
	var valid_foods: Array[food_characteristics] = []
	for food in available_foods:
		if food != null:
			valid_foods.append(food)

	if valid_foods.is_empty():
		push_warning("No food resources assigned!")
		return false

	var food = valid_foods.pick_random()
	var order_id = generate_order_id()

	var single = generate_single_characteristic(food)
	var double = generate_two_characteristics(food)
	var absolute = generate_absolute_descriptor(food)

	var available_categories: Array = []
	if not single.is_empty():
		available_categories.append("single")
	if not double.is_empty():
		available_categories.append("double")
	if not absolute.is_empty():
		available_categories.append("absolute")

	if available_categories.is_empty():
		push_warning("Selected food has no usable characteristics!")
		return false

	# Weighted category selection
	var roll = randf() * 100.0
	var category = ""

	if roll < 40.0 and not single.is_empty():
		category = "single"
	elif roll < 75.0 and not double.is_empty():
		category = "double"
	elif not absolute.is_empty():
		category = "absolute"
	else:
		category = available_categories.pick_random()

	var selected_order: Dictionary

	match category:
		"single":
			selected_order = single.pick_random()
		"double":
			selected_order = double.pick_random()
		"absolute":
			selected_order = absolute.pick_random()
	var morse_message = make_message(selected_order.message, selected_order.requirements)
	print("Generated message: ", morse_message)
	print("Requirements: ", selected_order.requirements)
	current_order_requirements = selected_order.requirements.duplicate()
	order_received.emit(
	order_id,
	morse_message,
	selected_order.requirements
	)
	await replay_order_audio()
	return true

func generate_single_characteristic(food: food_characteristics) -> Array:
	var messages: Array = []

	var characteristics: Array = []
	if not food.taste.is_empty():
		characteristics.append({
			"value": food.taste.pick_random(),
			"property": "taste"
		})
	if food.dry_wet != "":
		characteristics.append({
			"value": food.dry_wet,
			"property": "dry_wet"
		})

	if not characteristics.is_empty():
		var characteristic = characteristics.pick_random()
		var value = characteristic.value
		var requirement = {characteristic.property: value}

		messages.append({"message": "I want something that is %s." % value, "requirements": requirement})
		messages.append({"message": "Give me something that is %s." % value, "requirements": requirement})
		messages.append({"message": "My family is starving, we need food that is %s." % value, "requirements": requirement})

	if food.packaging != "":
		var requirement = {"packaging": food.packaging}
		messages.append({"message": "Give me something in a %s." % food.packaging, "requirements": requirement})

	if not food.types.is_empty():
		var value = food.types.pick_random()
		var requirement = {"types": value}
		messages.append({"message": "My son wants %s food!" % value, "requirements": requirement})
		messages.append({"message": "My daughter wants %s food!" % value, "requirements": requirement})
		messages.append({"message": "My dog wants %s food!" % value, "requirements": requirement})
		messages.append({"message": "Calling to you from the zone, we are in desperate need of %s." % value, "requirements": requirement})

	if not food.taste.is_empty():
		var value = food.taste.pick_random()
		var requirement = {"taste": value}
		messages.append({"message": "I want something that tastes %s." % value, "requirements": requirement})
		messages.append({"message": "My taste buds long for something %s." % value, "requirements": requirement})

	return messages

func generate_two_characteristics(food: food_characteristics) -> Array:
	var messages: Array = []

	if food.dry_wet != "" and food.packaging != "":
		var requirement = {
			"dry_wet": food.dry_wet,
			"packaging": food.packaging
		}
		messages.append({"message": "I want something %s in a %s." % [food.dry_wet, food.packaging], "requirements": requirement})

	if not food.types.is_empty() and food.packaging != "":
		var value = food.types.pick_random()
		var requirement = {
			"types": value,
			"packaging": food.packaging
		}
		messages.append({"message": "They're cutting off the trade route, we need %s food in a %s." % [value, food.packaging], "requirements": requirement})

	if not food.types.is_empty() and food.dry_wet != "":
		var value = food.types.pick_random()
		var requirement = {
			"types": value,
			"dry_wet": food.dry_wet
		}
		messages.append({"message": "Yo do you have some %s that is %s?" % [value, food.dry_wet], "requirements": requirement})

	if not food.taste.is_empty() and food.packaging != "":
		var value = food.taste.pick_random()
		var requirement = {
			"taste": value,
			"packaging": food.packaging
		}
		messages.append({"message": "Do you have something that tastes %s in a %s?" % [value, food.packaging], "requirements": requirement})

	return messages

func generate_absolute_descriptor(food: food_characteristics) -> Array:
	var messages: Array = []

	if food.item_name != "":
		var requirement = {"item_name": food.item_name}
		messages.append({"message": "I want %s." % food.item_name, "requirements": requirement})
		messages.append({"message": "Hey, can you hook me up with some %s?" % food.item_name, "requirements": requirement})
		messages.append({"message": "Yo i kinda want %s." % food.item_name, "requirements": requirement})

	if not food.absolute_descriptor.is_empty():
		var value = food.absolute_descriptor.pick_random()
		var requirement = {"absolute_descriptor": value}
		messages.append({"message": "I want something that is %s." % value, "requirements": requirement})

	return messages

func accept_request() -> void:
	if day_ending or request_active or not notif.visible:
		return
	request_active = true
	hide_notification()
	if not await generate_order():
		request_active = false
		show_notification_after_delay()

func show_notification_after_delay() -> void:
	await get_tree().create_timer(randf_range(2.0, 3.0)).timeout
	if not request_active and not day_ending:
		show_notification()

func stop_receiving() -> void:
	day_ending = true
	hide_notification()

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
	
func convert_to_morse(word: String) -> String:
	var result: Array[String] = []
	for letter in word.to_upper():
		if morse_dictionary.has(letter):
			result.append(morse_dictionary[letter])
		elif letter == " ":
			result.append("/")
	return " ".join(result)

func make_message(message: String, requirements: Dictionary) -> String:
	var displayed_message = message
	for property in requirements:
		var keyword = str(requirements[property])
		var morse = convert_to_morse(keyword)
		displayed_message = displayed_message.replace(keyword, morse)
	return displayed_message

func generate_order_id() -> String:
	var result := ""
	for i in range(GameProgress.id_length):
		result += alphabet.pick_random()
	return result

func play_morse_word(word: String) -> void:
	for letter in word.to_upper():
		if letter == " ":
			await get_tree().create_timer(0.4).timeout
			continue
		var index = letter.unicode_at(0) - 65
		if index < 0 or index >= morse_letter_audio.size():
			continue
		var audio = morse_letter_audio[index]
		if audio == null:
			continue
		morse_audio.stream = audio
		morse_audio.play()
		await morse_audio.finished
		await get_tree().create_timer(0.2).timeout

func replay_order_audio() -> void:
	if is_audio_playing or current_order_requirements.is_empty():
		return

	is_audio_playing = true

	for value in current_order_requirements.values():
		await play_morse_word(str(value))
		await get_tree().create_timer(0.5).timeout

	is_audio_playing = false
