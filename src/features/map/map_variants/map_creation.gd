extends Node2D

@onready var paths = $Paths
@onready var levels = $Levels


func _ready() -> void:
    print("MAP CREATION")

    for level in levels.get_children():
        pass
        
