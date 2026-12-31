extends Node

signal enounter_count_changed(count: int)

var _complete_levels: Dictionary = {
	0: true,
	1: false,
	2: false,
	3: false,
	4: false,
	5: false,
	6: false,
	7: false,
	8: false,
}

var _current_level: int = 0
var _encounter_count: int = 0
var _location: int = 0

func get_current_level() -> int:
	return _current_level

func update_current_level(level: int) -> void:
	_current_level = level

func reset_encounter() -> void:
	_encounter_count = 0

func add_encounter() -> void:
	_encounter_count = _encounter_count + 1
	enounter_count_changed.emit(_encounter_count)

func get_encounter_count() -> int:
	return _encounter_count


func update_location(loc: int) -> void:
	_location = loc

func get_location() -> int:
	return _location

func finish_level(level: int) -> void:
	_complete_levels[level] = true

func get_completed_level(level: int) -> bool:
	return _complete_levels[level]
