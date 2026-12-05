extends Interactable

func interact() -> void:
	var manager = get_tree().get_first_node_in_group("food_manager")

	if manager:
		manager.start_morse_input()
