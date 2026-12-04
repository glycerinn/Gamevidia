extends Button

func _on_pressed() -> void:
	var manager = get_tree().get_first_node_in_group("food_manager")
	if manager:
		manager.submit_food()
