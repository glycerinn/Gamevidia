extends Node3D
var morseClicked = false
var morseGuide = false

var morse_input_started := false
signal machineClicked


@export var raycast: RayCast3D
@onready var mmCollider = $"../Intro Scene/MorseMachine/Area3D"
@onready var dits = $"../Intro Scene/Dits"
@onready var dahs = $"../Intro Scene/Dahs"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("food_manager")
	pass # Replace with function body.
	machineClicked.connect(left_right)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		
	pass

func start_morse_input() -> void:
	if morseClicked == false:
		Dialogic.start("morse_guide")
		morseClicked = true
	#if Dialogic.current_timeline != null:
		#return

func left_right(string):
	if string == "left":
		print("left")
		dits.play()
		
	elif string == "right":
		print("right")
		dahs.play()
		
	morse_input_started = true
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and raycast.get_collider() == mmCollider:
		if event.button_index == MOUSE_BUTTON_LEFT:
			left_right("left")
			#add_morse_character(".")
			#get_viewport().set_input_as_handled()
			pass
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			left_right("right")
			
			
			pass
			#add_morse_character("-")
			#get_viewport().set_input_as_handled()
	
func start_morse_guide() -> void:
	if morseClicked == true && morseGuide == false:
		Dialogic.start("morse_guide_after")
		morseClicked = true
