extends CanvasLayer

@export var debug: bool = true
var transitioning := false
@onready var color_rect: ColorRect = $ColorRect



func change_scene(scene_path: String) -> void:
    if debug:
        get_tree().change_scene_to_file(scene_path)
        return	
    if transitioning:
        return

    transitioning = true

	# Fade to black
    var tween = create_tween()
    tween.tween_property(color_rect, "modulate:a", 1.0, 0.5)

    await tween.finished

    # Change scene
    get_tree().change_scene_to_file(scene_path)

    # Fade back in
    tween = create_tween()
    tween.tween_property(color_rect, "modulate:a", 0.0, 0.5)

    await tween.finished

    transitioning = false