class_name food_grab
extends Area3D

@onready var model: Node3D = $Model

# Called when the node enters the scene tree for the first time.
func pickup_to(hand_anchor: Node3D):
	var held_copy = model.duplicate()
	for child in hand_anchor.get_children():
		child.queue_free()
	hand_anchor.add_child(held_copy)
	held_copy.transform = Transform3D.IDENTITY
