extends Camera3D

@onready var raycast = $RayCast3D
@onready var reticle = $CenterContainer
@export_range(0.1, 1.5, 0.1) var sensitivity := 0.01
const bobFreq = 2.0
const bobAmp = 0.08
var can_look := true
var t

@export var horizontal_limit := 60.0
var initial_horizontal_rotation: float

#camera for the main menu

func _ready() -> void:
	pass
	initial_horizontal_rotation = rotation_degrees.y
	Dialogic.signal_event.connect(focus_camera)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
		t = delta * 0.3
		rotation.x = lerp_angle(rotation.x, 0.20, t)
	
func _physics_process(delta: float) -> void:
	raycast.force_raycast_update()
	
func focus_camera(string): 
	if string == "focus":
		print("I am focused")
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		sensitivity = 0.1
		reticle.show()
		pass

func _unhandled_input(_event: InputEvent) -> void:
	#if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED and Input.is_action_just_pressed("click_l"):
		#Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	#
	#if Input.is_action_pressed("escape"):
		#Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	pass
# ---------- Camera rotation ----------
func _input(event: InputEvent):
	#print(event)
	#print(Input.mouse_mode)
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_SHIFT:
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
				Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
			else:
				Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
		if event.keycode == KEY_ESCAPE:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	if event is InputEventMouseMotion:
		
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
				print("I am interacting")
				handle_interaction(raycast.get_collider())
			#else:
				##try_cursor_interaction(event.position)
				#get_viewport().set_input_as_handled()
			
func handle_interaction(target):
	var current = target as Node

	while current != null:
		if current is Interactable:
			current.interact()
			return
		current = current.get_parent()
		
