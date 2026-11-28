extends PanelContainer

@onready var idlabel = $VBoxContainer/IDLabel
@onready var requestlabel = $VBoxContainer/Request

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()

func show_request(order_id: int, request: String):
	idlabel.text = "Order ID: " + str(order_id)
	requestlabel.text = "Request: " + str(request)
	show()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
