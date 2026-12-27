extends Control

signal direction(got_to: String)

@onready var left: Button = %VBoxContainer/HBoxContainer/Left
@onready var middle: Button = %VBoxContainer/HBoxContainer/Middle
@onready var right: Button = %VBoxContainer/HBoxContainer/Left

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	direction.connect(travel_to)
	# left.button_up.connect(_emit_direction.bind("left"))
	# middle.button_up.connect(_emit_direction.bind("left"))
	# right.button_up.connect(_emit_direction.bind("left"))


func travel_to(direction: String) -> void:
	match direction:
		"Left":
			print("Going Left")
		"Middle":
			print("Going Mid")
		"Right":
			print("Going Right")
		_:
			print("Going Nowhere")
