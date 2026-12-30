extends Control

const WORLD_MAP = "res://features/map/world_map.tscn"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var enter_combat = find_child("Button")
	enter_combat.button_up.connect(enter_encounter)


func enter_encounter() -> void:
	print("Going into combat")
	print("Okay Im loading....")

	print("Return button pressed")
	get_tree().change_scene_to_file(WORLD_MAP)
