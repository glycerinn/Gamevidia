class_name food_grab
extends Interactable

@export var food_data: food_characteristics
@onready var model: Node3D = $"../Model"

func pickup_to(held_model: Node3D) -> void:
	if food_data == null:
		push_warning("No FoodData assigned to " + name)
		return

	for child in held_model.get_children():
		child.queue_free()

	if held_model.has_meta("food_data"):
		held_model.remove_meta("food_data")

	var held_copy = model.duplicate()
	held_model.add_child(held_copy)
	held_copy.transform = Transform3D.IDENTITY
	held_model.set_meta("food_data", food_data)
