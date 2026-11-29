extends Interactable

@onready var receiver = get_parent()
# Called when the node enters the scene tree for the first time.

func interact():
	if not receiver.notif.visible:
		return
	receiver.accept_request()
