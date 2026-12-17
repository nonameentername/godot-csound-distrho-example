extends Control

@onready var bridge: CsoundDistrhoBridge = $Bridge
@onready var title_label: Label = $Margin/VBox/Header/Title
@onready var meta_label: Label = $Margin/VBox/Header/Meta
@onready var volume_slider: HSlider = $Margin/VBox/ParamsPanel/ParamsMargin/VolumeRow/VolumeSlider
@onready var volume_value: Label = $Margin/VBox/ParamsPanel/ParamsMargin/VolumeRow/VolumeValue
@onready var keyboard: PianoKeyboard = $Margin/VBox/KeyboardPanel/KeyboardMargin/PianoKeyboard

var _updating_from_host := false


func _ready() -> void:
	volume_slider.min_value = 0.0
	volume_slider.max_value = 1.0
	volume_slider.step = 0.001
	volume_slider.value = 0.5
	_update_volume_label(0.5)

	volume_slider.drag_started.connect(func(): bridge.begin_edit(0))
	volume_slider.drag_ended.connect(func(_changed: bool): bridge.end_edit(0))
	volume_slider.value_changed.connect(_on_volume_changed)

	keyboard.note_on.connect(func(ch: int, note: int, vel: int): bridge.send_note(ch, note, vel))
	keyboard.note_off.connect(func(ch: int, note: int): bridge.send_note(ch, note, 0))

	bridge.plugin_info_loaded.connect(_on_plugin_info_loaded)
	bridge.parameters_loaded.connect(_on_parameters_loaded)
	bridge.parameter_changed.connect(_on_parameter_changed)
	bridge.midi_notes_changed.connect(keyboard.set_midi_notes)


func _update_volume_label(v: float) -> void:
	volume_value.text = "%.2f dB" % v


func _on_volume_changed(v: float) -> void:
	_update_volume_label(v)
	if not _updating_from_host:
		bridge.set_parameter(0, v)


func _on_plugin_info_loaded(info: Dictionary) -> void:
	title_label.text = str(info.get("name", "GodotCsoundDistrhoExample"))
	var desc := str(info.get("description", ""))
	var ver := str(info.get("version", ""))
	meta_label.text = ("%s %s" % [desc, ("v" + ver) if ver != "" else ""]).strip_edges()


func _on_parameters_loaded(values: Array) -> void:
	if values.size() > 0:
		_updating_from_host = true
		volume_slider.value = float(values[0])
		_update_volume_label(float(values[0]))
		_updating_from_host = false


func _on_parameter_changed(index: int, _symbol: String, value: float) -> void:
	if index == 0:
		_updating_from_host = true
		volume_slider.value = value
		_update_volume_label(value)
		_updating_from_host = false
