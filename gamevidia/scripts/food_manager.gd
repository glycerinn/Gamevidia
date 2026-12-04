extends Node

@export var submit_button: Button
@export var player_pivot: Node3D

var drop_spot: Area3D

func _ready() -> void:
	add_to_group("food_manager")
	drop_spot = get_tree().get_first_node_in_group("food_drop_spot")
	submit_button.hide()

func _process(_delta: float) -> void:
	if not is_instance_valid(drop_spot):
		return
	var at_desk = not player_pivot.is_turned
	var has_food = drop_spot.has_food()
	submit_button.visible = at_desk and has_food

func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_ENTER or event.keycode == KEY_KP_ENTER:
			if submit_button.visible:
				submit_food()

func submit_food() -> void:
	if is_instance_valid(drop_spot):
		drop_spot.submit_food()
