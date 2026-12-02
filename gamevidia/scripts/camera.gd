extends Camera3D

@onready var raycast = $RayCast3D
@export_range(0.1, 1.5, 0.1) var sensitivity := 0.3
const bobFreq = 2.0
const bobAmp = 0.08
var can_look := true

@export var horizontal_limit := 60.0
var initial_horizontal_rotation: float

func _ready() -> void:
	pass
	initial_horizontal_rotation = rotation_degrees.y
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _physics_process(_delta: float) -> void:
	pass
	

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
				var target = raycast.get_collider()
				if target is Interactable:
					target.interact()

func _unhandled_input(_event: InputEvent) -> void:
	if not can_look:
		return
		
	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED and Input.is_action_just_pressed("click_l"):
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	if Input.is_action_pressed("escape"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func set_look_enabled(enabled: bool):
	can_look = enabled
