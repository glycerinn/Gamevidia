extends Area3D

@onready var placed_food: Marker3D = $PlacedFood

var current_food: Node3D = null
var current_food_data: food_characteristics = null

func _ready() -> void:
	add_to_group("food_drop_spot")

func place_food(held_model: Node3D) -> void:
	if current_food != null:
		return
	if held_model.get_child_count() == 0:
		return

	current_food = held_model.get_child(0)
	current_food_data = held_model.get_meta("food_data", null)

	held_model.remove_child(current_food)

	if held_model.has_meta("food_data"):
		held_model.remove_meta("food_data")

	placed_food.add_child(current_food)
	current_food.transform = Transform3D.IDENTITY
	current_food.scale = Vector3.ONE * 8.0

func submit_food() -> void:
	if current_food == null:
		return

	current_food.queue_free()
	current_food = null
	current_food_data = null

func has_food() -> bool:
	return is_instance_valid(current_food)
