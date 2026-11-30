extends PanelContainer
signal request_completed

@onready var idlabel = $VBoxContainer/IDLabel
@onready var requestlabel = $VBoxContainer/Request
@onready var toggleButton = $"../ToggleButton"
@onready var completeButton = $VBoxContainer/CompleteButton

var submitted_morse := ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	toggleButton.text = "Reopen"
	print("Toggle button found: ", toggleButton)
	completeButton.pressed.connect(start_morse_input)
	toggleButton.button_down.connect(toggle_panel)
	print("Button signal connected!")

func show_request(order_id: int, request: String):
	idlabel.text = "Order ID: " + str(order_id)
	requestlabel.text = "Request: " + str(request)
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
		

func start_morse_input():
	if Dialogic.current_timeline != null:
		return
	Dialogic.VAR.morse_input = ""
	Dialogic.timeline_ended.connect(finish_morse_input, CONNECT_ONE_SHOT)
	Dialogic.start("morse_input")

func finish_morse_input():
	submitted_morse = str(Dialogic.VAR.morse_input)
	print("Submitted Morse Code: ", submitted_morse)
	hide()
	request_completed.emit()
