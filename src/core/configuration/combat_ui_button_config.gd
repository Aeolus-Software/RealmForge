extends VBoxContainer

signal combat_ui_type_edited(ui_type: VariationConfigs.CombatUIType)
const UI_TYPE = VariationConfigs.CombatUIType
var _selected_combat_ui: UI_TYPE = VariationConfigs.selected_combat_ui
@onready var _selected_ui_option_label: Label = $SelectedUIOption

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_selected_combat_ui = VariationConfigs.selected_combat_ui
	_update_combat_ui_type(_selected_combat_ui)

func _on_combat_ui_option_1_toggled(toggled_on: bool) -> void:
	if toggled_on:
		_update_combat_ui_type(UI_TYPE.OPTION_1)

func _on_combat_ui_option_2_toggled(toggled_on: bool) -> void:
	if toggled_on:
		_update_combat_ui_type(UI_TYPE.OPTION_2)

func _update_combat_ui_type(ui_type: UI_TYPE) -> void:
	_selected_combat_ui = ui_type
	combat_ui_type_edited.emit(_selected_combat_ui)
	
	match _selected_combat_ui:
		UI_TYPE.OPTION_1:
			_selected_ui_option_label.text = "Option 1 Selected"
		UI_TYPE.OPTION_2:
			_selected_ui_option_label.text = "Option 2 Selected"
