extends Node

var id_length := 1
const MAX_ID_LENGTH := 5

func day_passed() -> void:
	id_length = min(id_length + 1, MAX_ID_LENGTH)
	print("Next day ID length: ", id_length)

func day_failed() -> void:
	id_length = 1
	print("ID length reset to: ", id_length)
