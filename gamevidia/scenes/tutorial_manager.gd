extends Node3D

var morse_input_started := false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_morse_input() -> void:
	if Dialogic.current_timeline != null:
		return
	morse_input_started = true
	print("I am being interacted with")
