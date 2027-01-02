extends Control

signal level_selected(level_id: int)

enum Location {MORDOR,
ALFHEIM,
ASGARD,
MIDGARD,
JOTUNHEIM,
NIFLHEIM,
VANAHEIM,
MUSPELHEIM,
NIDAVELLIR,
}

const LOCATION_SCENE = "res://features/map/locations/location.tscn"
const CENTRAL_SCENE = "res://features/central_hub/central_hub.tscn"

@export var end_count = 20
@export var max_drag_distance: float = 400.0
@export var return_speed: float = 5.0

# MUST FIND A WAY TO DISCONNECT THE CONNECTIONS
var connections: Dictionary = {
	0: {"right": 1},
	1: {"right": 2, "left": 0},
	2: {"left": 1, "right": 3, "down": 4},
	3: {"left": 2},
	4: {"up": 2}
}

var current_level: int = 0
var is_moving: bool = false

var current_num_encounters = 0
var rng = RandomNumberGenerator.new()

var dragging: bool = false
var drag_speed: float = 1.0


@onready var player: Sprite2D = $Player
@onready var levels: Dictionary = {
	0: $Levels/Level0,
	1: $Levels/Level1,
	2: $Levels/Level2,
	3: $Levels/Level3,
	4: $Levels/Level4
}
@onready var info_label = $Info/TitleTab/LocationName
@onready var descript_label = $Info/LocationDescription
@onready var camera = $Player/Camera2D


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

	current_level = EncounterState.get_current_level()
	player.global_position = levels[current_level].global_position
	camera.offset = Vector2.ZERO
	camera.reset_smoothing()
	camera.force_update_scroll()

	var line0 = find_child("Path0To1", true)
	line0.add_point(levels[0].global_position)
	line0.add_point(levels[1].global_position)
	var line1 = find_child("Path1To2", true)
	line1.add_point(levels[1].global_position)
	line1.add_point(levels[2].global_position)
	var line2 = find_child("Path2To3", true)
	line2.add_point(levels[2].global_position)
	line2.add_point(levels[3].global_position)
	var line3 = find_child("Path2To4", true)
	line3.add_point(levels[2].global_position)
	line3.add_point(levels[4].global_position)

	show_location_info()


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			dragging = event.pressed
	
	elif event is InputEventMouseMotion and dragging:
		camera.offset -= event.relative / camera.zoom

		# Prevent dragging too far from the player
		camera.offset = camera.offset.limit_length(max_drag_distance)

func _unhandled_input(event: InputEvent) -> void:
	if is_moving:
		return

	if event.is_action_pressed("ui_right"):
		move_player("right")

	elif event.is_action_pressed("ui_left"):
		move_player("left")

	elif event.is_action_pressed("ui_up"):
		move_player("up")

	elif event.is_action_pressed("ui_down"):
		move_player("down")

	elif event.is_action_pressed("ui_accept"):
		# print("Enter Level")
		# print(str(current_level))
		EncounterState.update_location(current_level)
		travel_to("location")
		# level_selected.emit(current_level)

func _process(delta: float) -> void:
	if not dragging:
		camera.offset = camera.offset.lerp(Vector2.ZERO, return_speed * delta)

func move_player(direction: String) -> void:
	var available_paths: Dictionary = connections[current_level]
 
	if not available_paths.has(direction):
		return
 
	if not EncounterState.get_completed_level(current_level):
		return

	var next_level: int = available_paths[direction]
 
	is_moving = true
 
	print("Create Tweening")
	var tween := create_tween()
 
	tween.tween_property(
		player,
		"global_position",
		levels[next_level].global_position,
		0.90
	)
 
	await tween.finished 
	print("Onto next level")
	current_level = next_level
	is_moving = false
	EncounterState.update_current_level(current_level)
	show_location_info(current_level)

func show_location_info(level: int = 0) -> void:
	info_label.text = Location.keys()[level]
	var completed = EncounterState.get_completed_level(level)
	descript_label.text = "Dangerous Place" + str(level) + " - completed: " + str(completed)

func travel_to(direction: String) -> void:
	EncounterState.add_encounter()
	match direction:
		"location":
			SceneTransition.change_scene(LOCATION_SCENE)
			# get_tree().change_scene_to_file(LOCATION_SCENE)
		"Central_Hub":
			SceneTransition.change_scene(CENTRAL_SCENE)
			# get_tree().change_scene_to_file(CENTRAL_SCENE)
		_:
			print("Going Nowhere")
			SceneTransition.change_scene(LOCATION_SCENE)
			# get_tree().change_scene_to_file(LOCATION_SCENE)
