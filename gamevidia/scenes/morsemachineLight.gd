extends SpotLight3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Dialogic.signal_event.connect(unhide)
	pass # Replace with function body.

func unhide(string):
	if string == "morseMachine":
		show()
	
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
