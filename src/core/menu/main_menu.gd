extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_combat_button_up() -> void:
	print("Combat button pressed")
	# This could be changed to hide and show
	get_tree().change_scene_to_packed(load("res://features/combat/combat.tscn")) # PLEASE REPLACE

func _on_configure_button_up() -> void:
	# This could be changed to hide and show
	print("Configure button pressed")
	get_tree().change_scene_to_packed(load("res://core/configuration/configure.tscn")) # PLEASE REPLACE

func _on_play_button_up():
	print("Start Game Button pressed")
	get_tree().change_scene_to_packed(load("res://core/configuration/configure.tscn"))

func _on_exit_button_up():
	print("Exit Button pressed")
	get_tree().quit()
	
