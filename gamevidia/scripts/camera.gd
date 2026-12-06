extends Camera3D

@onready var raycast = $RayCast3D
@export_range(0.01, 1.5, 0.01) var sensitivity := 0.01
const bobFreq = 2.0
const bobAmp = 0.08
var can_look := true

@onready var hand_anchor: Node3D = $HandAnchor
@onready var held_model: Node3D = $HandAnchor/HeldModel

@export var horizontal_limit := 60.0
var initial_horizontal_rotation: float

func _ready() -> void:
	pass
	initial_horizontal_rotation = rotation_degrees.y
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _physics_process(_delta: float) -> void:
	raycast.force_raycast_update()
	update_morse_machine_hover()
	

# ---------- Camera rotation ----------
func _input(event: InputEvent):
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_SHIFT:
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
				Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
			else:
				Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		if event.keycode == KEY_ESCAPE:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotation_degrees.y -= event.screen_relative.x * sensitivity
		var min_rotation = initial_horizontal_rotation - horizontal_limit
		var max_rotation = initial_horizontal_rotation + horizontal_limit
		rotation_degrees.y = clampf(rotation_degrees.y, min_rotation, max_rotation)
		rotation_degrees.x -= event.screen_relative.y * sensitivity
		rotation_degrees.x = clampf(rotation_degrees.x, -90, 90)
		
	if event is InputEventMouseButton and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			raycast.force_raycast_update()
			if raycast.is_colliding():
				handle_interaction(raycast.get_collider())
			else:
				try_cursor_interaction(event.position)
				get_viewport().set_input_as_handled()

func _unhandled_input(_event: InputEvent) -> void:
	if not can_look:
		return
		
	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED and Input.is_action_just_pressed("click_l"):
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	if Input.is_action_pressed("escape"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		
func set_shelf_mode(enabled: bool) -> void:
	can_look = enabled
	if enabled:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func set_look_enabled(enabled: bool):
	can_look = enabled
	
func try_cursor_interaction(screen_position: Vector2):
	var origin = project_ray_origin(screen_position)
	var direction = project_ray_normal(screen_position)
	var query = PhysicsRayQueryParameters3D.create(origin, origin + direction * 5.0)
	query.collide_with_areas = true
	query.collision_mask = raycast.collision_mask
	var hit = get_world_3d().direct_space_state.intersect_ray(query)
	if not hit.is_empty():
		handle_interaction(hit.collider)

func handle_interaction(target):
	var current = target as Node

	while current != null:
		if current is food_grab:
			current.pickup_to(held_model)
			return
		elif current.is_in_group("food_drop_spot"):
			current.place_food(held_model)
			return
		elif current is Interactable:
			current.interact()
			return

		current = current.get_parent()
		
func update_morse_machine_hover() -> void:
	var food_manager = get_tree().get_first_node_in_group("food_manager")
	if food_manager == null or food_manager.request_panel == null:
		return

	var machine_hovered := false

	if raycast.is_colliding():
		var current = raycast.get_collider() as Node

		while current != null:
			if current.is_in_group("morse_machine"):
				machine_hovered = true
				break
			current = current.get_parent()

	food_manager.request_panel.morse_machine_hovered = machine_hovered
