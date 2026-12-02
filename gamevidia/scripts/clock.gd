
extends Node3D

signal day_over

@export var day_duration := 10.0
@onready var timer_label: Label3D = $Label3D

var time_left := 0.0
var day_started := false

func _ready():
	time_left = day_duration
	update_clock()

func start_day():
	time_left = day_duration
	day_started = true

func _process(delta):
	if not day_started:
		return

	time_left -= delta
	time_left = max(time_left, 0.0)
	update_clock()

	if time_left <= 0.0:
		day_started = false
		day_over.emit()

func update_clock():
	timer_label.text = str(ceil(time_left))
