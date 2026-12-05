extends Node

var id_length := 1
const MAX_ID_LENGTH := 5
var last_day_passed := false

func day_passed() -> void:
	last_day_passed = true
	id_length = min(id_length + 1, MAX_ID_LENGTH)
	print("Day passed! Next day ID length: ", id_length)

func day_failed() -> void:
	last_day_passed = false
	id_length = 1
	print("Day failed! ID length reset to: ", id_length)
