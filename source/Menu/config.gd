extends Node

signal bgm_volume_changed(value: float)
signal sfx_volume_changed(value: float)

const FILE_PATH: String = "user://settings.cfg"

#region vars
var bgm_volume: float = 0.5:
	set(value):
		bgm_volume = clamp(value,0,1)
		bgm_volume_changed.emit(bgm_volume)

var sfx_volume: float = 0.5:
	set(value):
		sfx_volume = clamp(value,0,1)
		sfx_volume_changed.emit(sfx_volume)


var schema: Dictionary[StringName,Setting] = {
	&"bgm_volume": Setting.new("AUDIO", 0.5),
	&"sfx_volume": Setting.new("AUDIO", 0.5),
}
#endregion vars

class Setting:
	var section: String
	var default: Variant
	
	func _init(in_section: String, in_defaukt: Variant) -> void:
		section = in_section
		default = in_defaukt

func load_settings() -> void:
	var config: ConfigFile = ConfigFile.new()
	var err: Error = config.load(FILE_PATH)
	
	for variable_name in schema:
		var definition: Setting = schema[variable_name]
		var value: Variant
		if err == OK:
			value = config.get_value(definition.section,variable_name,definition.default)
		else:
			value = definition.default
		set(variable_name, value)

func save_settings() -> void:
	var config: ConfigFile = ConfigFile.new()

	for variable_name in schema:
		var definition: Setting = schema[variable_name]
		config.set_value(definition.section, variable_name, get(variable_name))
		var err: Error = config.save(FILE_PATH)
		if err != OK:
			push_warning("Unable to save config to %s" % FILE_PATH)

func _ready() -> void:
	load_settings()
