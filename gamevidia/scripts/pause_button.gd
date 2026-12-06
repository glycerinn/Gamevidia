extends Button

@export var pause_menu: Control
@onready var click_sfx: AudioStreamPlayer =$"../../ClickSFX"

func _ready() -> void:
	pressed.connect(_on_pause_pressed)

func _on_pause_pressed() -> void:
	click_sfx.play()
	pause_menu.open_pause_menu()
