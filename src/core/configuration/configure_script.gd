extends Control

const TITLE_SCREEN: PackedScene = preload("res://core/game.tscn")
const CENTRAL_HUB: PackedScene = preload("res://features/central_hub/central_hub.tscn")


func return_to_debug() -> void:
	get_tree().change_scene_to_packed(TITLE_SCREEN)

func _on_player_health_config_player_starting_health_edited(health: int) -> void:
	VariationConfigs.player_starting_health = health

func _on_combat_ui_config_combat_ui_type_edited(ui_type: VariationConfigs.CombatUIType) -> void:
	VariationConfigs.selected_combat_ui = ui_type


func _on_begin_game() -> void:
	print("Beginning Game")
	get_tree().change_scene_to_packed(CENTRAL_HUB)
