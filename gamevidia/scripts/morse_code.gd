extends Interactable

@onready var morseChart = $"../../../CanvasLayer/MorseCheat"
# Called when the node enters the scene tree for the first time.

func interact():
	morseChart.toggle_cheat()
	
	var manager = get_tree().get_first_node_in_group("food_manager")

	if manager:
		if manager.start_morse_guide()!= null:
			manager.start_morse_guide()
