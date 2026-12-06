extends Node3D

@onready var beat_buttons = [
	$"../BeatRow/Beat1",
	$"../BeatRow/Beat2",
	$"../BeatRow/Beat3",
	$"../BeatRow/Beat4"
]

@onready var bass_buttons = [
	$"../BassRow/Bass1",
	$"../BassRow/Bass2",
	$"../BassRow/Bass3",
	$"../BassRow/Bass4"
]

@onready var synth_buttons = [
	$"../SynthRow/Synth1",
	$"../SynthRow/Synth2",
	$"../SynthRow/Synth3",
	$"../SynthRow/Synth4"
]

@onready var pad_buttons = [
	$"../PadRow/Pad1",
	$"../PadRow/Pad2",
	$"../PadRow/Pad3",
	$"../PadRow/Pad4"
]

var button_rows = []
var last_buttons = []

func _ready():
	button_rows = [
		beat_buttons,
		bass_buttons,
		synth_buttons,
		pad_buttons
	]

	for row_index in range(button_rows.size()):
		last_buttons.append(null)

		for button in button_rows[row_index]:
			button.activated.connect(
				_on_button_activated.bind(row_index)
			)

func _on_button_activated(button, row):
	if last_buttons[row] == button:
		reset_row(row)
		last_buttons[row] = null
	else:
		reset_row(row)

		button.set_active(true)
		last_buttons[row] = button

func reset_row(row):
	for button in button_rows[row]:
		button.set_active(false)
