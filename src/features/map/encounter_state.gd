extends Node

signal enounter_count_changed(count: int)

var _encounter_count: int = 0
var _location: int = 0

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