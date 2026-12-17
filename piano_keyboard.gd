extends Control
class_name PianoKeyboard

signal note_on(channel: int, note: int, velocity: int)
signal note_off(channel: int, note: int)

const FIRST_NOTE := 21
const LAST_NOTE := 108
const BLACK_SEMITONES := {1: true, 3: true, 6: true, 8: true, 10: true}

var _white_notes: Array[int] = []
var _black_keys: Array[Dictionary] = []
var _ui_notes: Dictionary = {}
var _midi_notes: Dictionary = {}
var _pointer_down := false
var _pointer_note := -1

const KEY_BINDINGS := {
	KEY_A: 60, KEY_W: 61, KEY_S: 62, KEY_E: 63, KEY_D: 64,
	KEY_F: 65, KEY_T: 66, KEY_G: 67, KEY_Y: 68, KEY_H: 69,
	KEY_U: 70, KEY_J: 71, KEY_K: 72,
}


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP
	focus_mode = Control.FOCUS_ALL
	for note in range(FIRST_NOTE, LAST_NOTE + 1):
		if BLACK_SEMITONES.has(note % 12):
			_black_keys.append({"note": note, "white_index": _white_notes.size()})
		else:
			_white_notes.append(note)
	queue_redraw()


func set_midi_notes(notes: PackedInt32Array) -> void:
	_midi_notes.clear()
	for n in notes:
		_midi_notes[n] = true
	queue_redraw()


func _is_active(note: int) -> bool:
	return _ui_notes.has(note) or _midi_notes.has(note)


func _trigger_on(note: int) -> void:
	if note < 0 or _ui_notes.has(note):
		return
	_ui_notes[note] = true
	note_on.emit(0, note, 100)
	queue_redraw()


func _trigger_off(note: int) -> void:
	if note < 0 or not _ui_notes.has(note):
		return
	_ui_notes.erase(note)
	note_off.emit(0, note)
	queue_redraw()


func _note_at(pos: Vector2) -> int:
	if size.x <= 0.0 or size.y <= 0.0:
		return -1
	var num_white := float(_white_notes.size())
	var white_w := size.x / num_white
	var black_w := white_w * 0.65
	var black_h := size.y * 0.60

	if pos.y <= black_h:
		for bk in _black_keys:
			var x := float(bk["white_index"]) * white_w - black_w * 0.5
			if pos.x >= x and pos.x <= x + black_w:
				return int(bk["note"])

	var idx := clampi(int(pos.x / white_w), 0, _white_notes.size() - 1)
	return _white_notes[idx]


func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			grab_focus()
			_pointer_down = true
			var note := _note_at(event.position)
			_pointer_note = note
			_trigger_on(note)
		else:
			_pointer_down = false
			if _pointer_note >= 0:
				_trigger_off(_pointer_note)
				_pointer_note = -1
	elif event is InputEventMouseMotion and _pointer_down:
		var note := _note_at(event.position)
		if note != _pointer_note:
			if _pointer_note >= 0:
				_trigger_off(_pointer_note)
			_pointer_note = note
			if _pointer_note >= 0:
				_trigger_on(_pointer_note)


func _unhandled_key_input(event: InputEvent) -> void:
	if event is InputEventKey and not event.echo:
		if KEY_BINDINGS.has(event.keycode):
			var note: int = KEY_BINDINGS[event.keycode]
			if event.pressed:
				_trigger_on(note)
			else:
				_trigger_off(note)


func _draw() -> void:
	if _white_notes.is_empty() or size.x <= 0.0 or size.y <= 0.0:
		return

	var num_white := float(_white_notes.size())
	var white_w := size.x / num_white
	var black_w := white_w * 0.65
	var black_h := size.y * 0.60

	draw_rect(Rect2(Vector2.ZERO, size), Color(0.043, 0.051, 0.071), true)

	for i in range(_white_notes.size()):
		var note := _white_notes[i]
		var rect := Rect2(i * white_w, 0.0, white_w - 1.0, size.y)
		var color := Color(0.35, 0.62, 1.0) if _is_active(note) else Color(0.92, 0.94, 0.97)
		draw_rect(rect, color, true)

	for bk in _black_keys:
		var note: int = bk["note"]
		var x := float(bk["white_index"]) * white_w - black_w * 0.5
		var rect := Rect2(x, 0.0, black_w, black_h)
		var color := Color(0.24, 0.50, 0.95) if _is_active(note) else Color(0.09, 0.11, 0.15)
		draw_rect(rect, color, true)
		draw_rect(rect, Color(0.03, 0.04, 0.06), false, 1.0)
