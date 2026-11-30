extends Interactable

@onready var morseChart = $"../../../CanvasLayer/MorseCheat"
# Called when the node enters the scene tree for the first time.

func interact():
	morseChart.toggle_cheat()
