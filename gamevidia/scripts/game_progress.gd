extends Node

var id_length := 1
const MAX_ID_LENGTH := 5

var last_day_passed := false
var last_correct_orders := 0
var last_wrong_orders := 0
var bonus_message := ""

func day_passed() -> void:
	last_day_passed = true
	id_length = min(id_length + 1, MAX_ID_LENGTH)
	bonus_message = "BONUS: Your Morse ID difficulty has increased!"

func day_failed() -> void:
	last_day_passed = false
	id_length = 1
	bonus_message = "No bonus this time. Your Morse ID difficulty has reset."

func save_day_results(correct: int, wrong: int) -> void:
	last_correct_orders = correct
	last_wrong_orders = wrong
