extends Node3D

@onready var beat_buttons = [
	$"../BeatRow/beatButton",
	$"../BeatRow/beatButton2",
	$"../BeatRow/beatButton3",
	$"../BeatRow/beatButton4"
]

@onready var bass_buttons = [
	$"../BassRow/bassButton",
	$"../BassRow/bassButton2",
	$"../BassRow/bassButton3",
	$"../BassRow/bassButton4"
]

@onready var synth_buttons = [
	$"../SynthRow/synthButton",
	$"../SynthRow/synthButton2",
	$"../SynthRow/synthButton3",
	$"../SynthRow/synthButton4"
]

@onready var pad_buttons = [
	$"../PadRow/padButton",
	$"../PadRow/padButton2",
	$"../PadRow/padButton3",
	$"../PadRow/padButton4"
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
