extends Control

const WORLD_MAP = "res://features/map/world_map.tscn"
const LOCATION_1 = preload("res://assets/Blackrock.png")
const LOCATION_2 = preload("res://assets/Plains.png")
const LOCATION_3 = preload("res://assets/beach.png")
const LOCATION_4 = preload("res://assets/snow.png")



@onready var background: TextureRect = $Background


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var enter_combat = find_child("Button")
	enter_combat.button_up.connect(enter_encounter)

	var location = EncounterState.get_location()

	match location:
		1:
			background.texture = LOCATION_1
		2:
			background.texture = LOCATION_2
		3:
			background.texture = LOCATION_3
		4:
			background.texture = LOCATION_4
		_:
			pass


func enter_encounter() -> void:
	print("Going into combat")
	print("Okay Im loading....")
	print("Return button pressed")
	var current_level = EncounterState.get_location()
	EncounterState.finish_level(current_level)
	SceneTransition.change_scene(WORLD_MAP)
