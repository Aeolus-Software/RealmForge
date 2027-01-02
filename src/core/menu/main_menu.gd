extends CanvasLayer

const CONFIGURE: PackedScene = preload("res://core/configuration/configure.tscn")

func _on_play_button_up():
	print("Start Game Button pressed")
	get_tree().change_scene_to_packed(CONFIGURE)

func _on_exit_button_up():
	print("Exit Button pressed")
	get_tree().quit()
	
