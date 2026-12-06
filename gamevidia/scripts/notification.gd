extends Interactable

@onready var receiver = get_parent()

func interact() -> void:
	print("Notification clicked!")

	if not receiver.notif.visible:
		print("Notification is not visible!")
		return

	receiver.accept_request()
