extends Node3D
var morseClicked = false
var morseGuide = false

var morse_input_started := false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("food_manager")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		
	pass

func start_morse_input() -> void:
	if morseClicked == false:
		Dialogic.start("morse_guide")
		morseClicked = true
	#if Dialogic.current_timeline != null:
		#return
	morse_input_started = true
	
func start_morse_guide() -> void:
	if morseClicked == true && morseGuide == false:
		Dialogic.start("morse_guide")
		morseClicked = true
