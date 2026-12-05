extends PanelContainer

signal request_completed(is_id_correct: bool)

@onready var idlabel = $VBoxContainer/IDLabel
@onready var requestlabel = $VBoxContainer/Request
@onready var toggleButton = $"../ToggleButton"
@onready var completeButton = $VBoxContainer/CompleteButton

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

func _ready() -> void:
	hide()
	toggleButton.text = "Reopen"
	completeButton.hide()

	toggleButton.button_down.connect(toggle_panel)

func show_request(order_id: String, descriptor: String) -> void:
	current_order_id = order_id
	idlabel.text = "Order ID: " + order_id
	requestlabel.text = "Request: " + convert_to_morse(descriptor)
	show()
	toggleButton.text = "Minimize"

func toggle_panel() -> void:
	if visible:
		hide()
		toggleButton.text = "Reopen"
	else:
		show()
		toggleButton.text = "Minimize"

func convert_to_morse(word: String) -> String:
	var result = []

	for letter in word.to_upper():
		if letter == " ":
			result.append("/")
		elif morse_dictionary.has(letter):
			result.append(morse_dictionary[letter])

	return " ".join(result)

func start_morse_input() -> void:
	if Dialogic.current_timeline != null:
		return

	Dialogic.VAR.morse_input = ""
	Dialogic.timeline_ended.connect(finish_morse_input, CONNECT_ONE_SHOT)
	Dialogic.start("morse_input")

func finish_morse_input() -> void:
	submitted_morse = str(Dialogic.VAR.morse_input).strip_edges()

	var correct_morse = morse_dictionary.get(current_order_id, "")
	var is_correct = submitted_morse == correct_morse

	if is_correct:
		print("Correct Morse ID!")
		Dialogic.start("Right Request")
	else:
		print("Incorrect Morse ID!")
		Dialogic.start("Wrong ID")

	hide()
	request_completed.emit(is_correct)
