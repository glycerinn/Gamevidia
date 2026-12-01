extends PanelContainer
signal request_completed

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

var requested_food := ""
var submitted_morse := ""
var current_order_id: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	toggleButton.text = "Reopen"
	print("Toggle button found: ", toggleButton)
	completeButton.pressed.connect(start_morse_input)
	toggleButton.button_down.connect(toggle_panel)
	print("Button signal connected!")

func show_request(order_id: String, request: String):
	current_order_id = order_id
	idlabel.text = "Order ID: " + str(order_id)
	requestlabel.text = "Request: " + convert_to_morse(request)
	show()
	toggleButton.text = "Minimize"

func toggle_panel():
	print("Toggle button pressed!")
	if visible:
		hide()
		toggleButton.text = "Reopen"
	else:
		show()
		toggleButton.text = "Minimize"
		

func convert_to_morse(word: String) -> String:
	var result = []
	for letter in word.to_upper():
		if morse_dictionary.has(letter):
			result.append(morse_dictionary[letter])
	return " / ".join(result)

func start_morse_input():
	if Dialogic.current_timeline != null:
		return
	Dialogic.VAR.morse_input = ""
	Dialogic.timeline_ended.connect(finish_morse_input, CONNECT_ONE_SHOT)
	Dialogic.start("morse_input")

func finish_morse_input():
	submitted_morse = str(Dialogic.VAR.morse_input).strip_edges()
	var correct_morse = morse_dictionary[current_order_id]
	if submitted_morse == correct_morse:
		print("Correct Morse ID!")
		hide()
		request_completed.emit()
	else:
		Dialogic.start("Wrong ID")
