class_name food_grab
extends Interactable

@onready var model: Node3D = $"../Model"

# Called when the node enters the scene tree for the first time.
func pickup_to(held_model: Node3D):
	for child in held_model.get_children():
		child.queue_free()
	var held_copy = model.duplicate()
	held_model.add_child(held_copy)
	held_copy.transform = Transform3D.IDENTITY
