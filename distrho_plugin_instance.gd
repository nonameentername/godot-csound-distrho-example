@tool
extends CsoundDistrhoPluginInstance


func get_plugin_name() -> String:
	return "GodotCsoundDistrhoExample"


func get_uri() -> String:
	return "https://github.com/nonameentername/godot-csound-distrho-example"


func get_label() -> String:
	return "godot-csound-distrho-example"


func get_description() -> String:
	return "Godot Web UI + Csound DISTRHO plugin example"


func get_maker() -> String:
	return "godot-csound-distrho"


func get_homepage() -> String:
	return "https://github.com/nonameentername/godot-csound-distrho-example"


func get_license() -> String:
	return "MIT"


func get_version() -> String:
	return "0.1.0"


func get_unique_id() -> String:
	# unique_id should be 4 characters
	return "GCex"


func get_csd() -> String:
	return "res://default.csd"


func get_ui_width() -> int:
	return 920


func get_ui_height() -> int:
	return 240


func get_parameters() -> Array[CsoundDistrhoParameter]:
	return [
		CsoundDistrhoParameter.create(
			"Volume",
			"V",
			0.5,
			0.0,
			1.0,
			CsoundDistrhoParameter.Hint.HINT_PARAMETER_IS_AUTOMATABLE,
			"vol",
			"dB",
			"Volume used to change how loud sound is played",
			7
		)
	]
