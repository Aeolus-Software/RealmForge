extends Control

const WORLD_MAP = "res://features/map/world_map.tscn"
const LOCATION_1 = preload("res://assets/Blackrock.png")
const LOCATION_2 = preload("res://assets/Plains.png")

@onready var background: TextureRect = $Background


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var enter_combat = find_child("Button")
	enter_combat.button_up.connect(enter_encounter)

	var location = EncounterState.get_location()

	if (location == 1):
		background.texture = LOCATION_1
	else:
		background.texture = LOCATION_2		
	 
	


func enter_encounter() -> void:
	print("Going into combat")
	print("Okay Im loading....")

	print("Return button pressed")
	get_tree().change_scene_to_file(WORLD_MAP)
