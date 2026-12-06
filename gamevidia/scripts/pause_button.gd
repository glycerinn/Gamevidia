extends Button

@export var pause_menu: Control

func _ready() -> void:
	pressed.connect(_on_pause_pressed)

func _on_pause_pressed() -> void:
	pause_menu.open_pause_menu()
