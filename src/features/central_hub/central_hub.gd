extends Control

const WORLD_MAP: PackedScene = preload("res://features/map/world_map.tscn")

func _to_world_map() -> void:
	print("Finished Buying Items -- moving to world map")
	get_tree().change_scene_to_packed(WORLD_MAP)
