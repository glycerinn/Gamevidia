extends PanelContainer

signal request_completed(is_id_correct: bool)

@onready var idlabel = $VBoxContainer/IDLabel
@onready var requestlabel = $VBoxContainer/Request
@onready var toggleButton = $"../ToggleButton"
@onready var morse_input_label = $"../Morse Subtitle"
@onready var dit_sound: AudioStreamPlayer3D = $VBoxContainer/Dits
@onready var dah_sound: AudioStreamPlayer3D = $VBoxContainer/Dahs

var morse_dictionary = {
	"A": ".-", "B": "-...", "C": "-.-.", "D": "-..",
	"E": ".", "F": "..-.", "G": "--.", "H": "....",
	"I": "..", "J": ".---", "K": "-.-", "L": ".-..",
	"M": "--", "N": "-.", "O": "---", "P": ".--.",
	"Q": "--.-", "R": ".-.", "S": "...", "T": "-",
	"U": "..-", "V": "...-", "W": ".--", "X": "-..-",
	"Y": "-.--", "Z": "--.."
}

var current_order_id := ""
var submitted_morse := ""
var current_morse_input := ""
var is_morse_input_active := false
var cursor_visible := true
var cursor_timer := 0.0
var cursor_interval := 0.5
var morse_machine_hovered := false

func _ready() -> void:
	hide()
	toggleButton.text = "Reopen"
	toggleButton.button_down.connect(toggle_panel)
	update_morse_display()

func _process(delta: float) -> void:
	if not is_morse_input_active:
		return

	cursor_timer += delta
	if cursor_timer >= cursor_interval:
		cursor_timer = 0.0
		cursor_visible = not cursor_visible
		update_morse_display()

func show_request(order_id: String, message: String) -> void:
	current_order_id = order_id
	$VBoxContainer/IDLabel.text = "ID: " + order_id
	$VBoxContainer/Request.text = message
	show()
	toggleButton.text = "Minimize"

func toggle_panel() -> void:
	if visible:
		hide()
		toggleButton.text = "Reopen"
	else:
		show()
		toggleButton.text = "Minimize"

func start_morse_input() -> void:
	if is_morse_input_active:
		return

	current_morse_input = ""
	submitted_morse = ""
	is_morse_input_active = true
	cursor_visible = true
	cursor_timer = 0.0
	update_morse_display()
	print("Morse input started")

func _input(event: InputEvent) -> void:
	if not is_morse_input_active:
		return
	if event is InputEventMouseButton and event.pressed:
		if not morse_machine_hovered:
			return

		if event.button_index == MOUSE_BUTTON_LEFT:
			add_morse_character(".")
			dit_sound.play()
			get_viewport().set_input_as_handled()
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			add_morse_character("-")
			dah_sound.play()
			get_viewport().set_input_as_handled()

	elif event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_PERIOD:
				add_morse_character(".")
				dit_sound.play()
			KEY_MINUS, KEY_KP_SUBTRACT:
				add_morse_character("-")
				dah_sound.play()
			KEY_SPACE:
				add_morse_character(" ")
			KEY_BACKSPACE:
				if not current_morse_input.is_empty():
					current_morse_input = current_morse_input.left(current_morse_input.length() - 1)
					update_morse_display()
			KEY_ENTER, KEY_KP_ENTER:
				submit_morse_input()

		get_viewport().set_input_as_handled()

func add_morse_character(character: String) -> void:
	current_morse_input += character
	update_morse_display()

func update_morse_display() -> void:
	if not is_morse_input_active:
		morse_input_label.text = ""
		return

	var display_text = current_morse_input

	if cursor_visible:
		display_text += "_"

	morse_input_label.text = display_text

func submit_morse_input() -> void:
	if not is_morse_input_active:
		return

	is_morse_input_active = false

	# Remove trailing and leading spaces before comparison.
	submitted_morse = current_morse_input.strip_edges()

	var correct_morse = convert_to_morse(current_order_id)
	var is_correct = submitted_morse == correct_morse

	print("Submitted: ", submitted_morse)
	print("Expected: ", correct_morse)

	update_morse_display()
	hide()

	if is_correct:
		print("Correct Morse ID!")
		Dialogic.start("Right Request")
	else:
		print("Incorrect Morse ID!")
		Dialogic.start("Wrong ID")

	request_completed.emit(is_correct)

func convert_to_morse(word: String) -> String:
	var result: Array[String] = []

	for letter in word.to_upper():
		if morse_dictionary.has(letter):
			result.append(morse_dictionary[letter])

	return " ".join(result)
