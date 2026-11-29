extends PanelContainer
signal request_completed

@onready var idlabel = $VBoxContainer/IDLabel
@onready var requestlabel = $VBoxContainer/Request
@onready var toggleButton = $"../ToggleButton"
@onready var completeButton = $VBoxContainer/CompleteButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	toggleButton.text = "Reopen"
	print("Toggle button found: ", toggleButton)
	completeButton.pressed.connect(complete_request)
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
		
func complete_request():
	hide()
	request_completed.emit()
