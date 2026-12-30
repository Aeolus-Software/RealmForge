extends Control

const LOCATION_SCENE = "res://features/map/location.tscn"
const CENTRAL_SCENE = "res://features/central_hub/central_hub.tscn"

@export var end_count = 20

enum Location {
 	ASGARD, 
	ALFHEIM, 
	MIDGARD, 
	JOTUNHEIM, 
	MORDOR, 
	NIFLHEIM, 
	VANAHEIM, 
	MUSPELHEIM, 
	NIDAVELLIR,
}

var current_num_encounters = 0
var rng = RandomNumberGenerator.new()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("On Ready World Map")
	var choices = find_child("Choices", true)
	# choices.add_theme_font_size_override("cust", 50)

	# print(choices)	
	var location_count = rng.randi_range(2, 4)
	print(location_count)
	for l in range(location_count):
		var button = Button.new()
		button.text = "Choice" + str(l)
		if l % 2 == 0:
			button.button_up.connect(travel_to.bind("1"))
		else: 
			button.button_up.connect(travel_to.bind("2"))
		choices.add_child(button)
	
	var count = EncounterState.get_encounter_count()
	var encounter_label = find_child("EncounterCount", true)
	encounter_label.text = str(count) 

	if (count > end_count):
		choices.visible = false
		encounter_label.text = "Congratulations, you finished, please go back to central hub"
		var central_button = Button.new()
		central_button.button_up.connect(travel_to.bind("Central_Hub"))
		central_button.text = "Go back to central hub"
		var map_interface = find_child("WorldMapInterface", true)
		map_interface.add_child(central_button)
		EncounterState.reset_encounter()


func travel_to(direction: String) -> void:
	EncounterState.add_encounter()
	match direction:
		"1":
			EncounterState.update_location(1)
			get_tree().change_scene_to_file(LOCATION_SCENE)
		"2":
			EncounterState.update_location(2)
			get_tree().change_scene_to_file(LOCATION_SCENE)
		"Central_Hub":
			get_tree().change_scene_to_file(CENTRAL_SCENE)
		_:
			print("Going Nowhere")
			get_tree().change_scene_to_file(LOCATION_SCENE)
