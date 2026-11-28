extends Node3D

@onready var notif = $Notification/Notification
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Notification clicked!")
	notif.hide()
	receive_message()

func receive_message():
	while true:
		await get_tree().create_timer(randf_range(2.0, 4.0)).timeout
		if not notif.visible:
			notif.show()

func _on_notification_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			print(event)
			notif.hide()
