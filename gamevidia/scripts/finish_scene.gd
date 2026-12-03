extends Node2D

var button_type = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	$transition.show()
	$transition/AnimationPlayer.play("fade_out")
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

func _on_main_menu_pressed() -> void:
	button_type = "main"
	$transition.show()
	$transition/transition_timer.start()
	$transition/AnimationPlayer.play("fade_in")
	

func _on_transition_timer_timeout() -> void:
	if button_type == "main":
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
