extends Interactable

@onready var receiver = get_parent()

func interact() -> void:
	print("Receiver clicked!")

	if receiver.notif.visible:
		receiver.accept_request()
	elif receiver.request_active:
		receiver.replay_order_audio()
