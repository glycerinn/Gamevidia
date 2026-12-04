
extends Area3D

@onready var placed_food: Marker3D = $PlacedFood

var current_food: Node3D = null

func _ready() -> void:
	add_to_group("food_drop_spot")

func place_food(held_model: Node3D) -> void:
	if current_food != null:
		return
	if held_model.get_child_count() == 0:
		return

	current_food = held_model.get_child(0)
	held_model.remove_child(current_food)
	placed_food.add_child(current_food)
	current_food.transform = Transform3D.IDENTITY
	current_food.scale = Vector3.ONE * 8.0

func submit_food() -> void:
	if current_food == null:
		return

	current_food.queue_free()
	current_food = null

func has_food() -> bool:
	return current_food != null
