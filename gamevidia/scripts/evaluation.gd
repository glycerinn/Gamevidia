extends Control

@onready var results_label = $ResultText
@onready var bonus_label = $Message
@onready var title_label = $title

func _ready() -> void:
	results_label.text = "Correct Orders: %d\nWrong Orders: %d" % [
		GameProgress.last_correct_orders,
		GameProgress.last_wrong_orders
	]

	bonus_label.text = GameProgress.bonus_message

	if GameProgress.last_day_passed:
		title_label.text = "DAY PASSED!"
	else:
		title_label.text = "DAY FAILED!"
