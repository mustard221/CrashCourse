extends Node3D

@onready var progression_manager = $"../../ProgressionManager"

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

@onready var audio_manager = $"../../AudioManager"
@onready var alien_controller = $"../../Alien"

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

func check_alien_dance():
	var active_count = 0
	for button in last_buttons:
		if button != null:
			active_count += 1
	if active_count >= 4:
		alien_controller.play_dancing()
	else:
		alien_controller.play_idle()

func _on_button_activated(button, row):
	print("BUTTON ACTIVATED: ", button.name)
	var button_index = button_rows[row].find(button)
	if last_buttons[row] == button:
		reset_row(row)
		last_buttons[row] = null
		audio_manager.stop_row(row)
	else:
		reset_row(row)
		button.set_active(true)
		last_buttons[row] = button
		audio_manager.play_row(row, button_index)
	var active_count = get_active_layer_count()
	print("ACTIVE LAYER COUNT: ", active_count)
	print("VR PROGRESSION CHECK: ", active_count)
	progression_manager.on_active_layer_count_changed(active_count)
	check_alien_dance()

func reset_row(row):
	for button in button_rows[row]:
		button.set_active(false)
		
func get_active_layer_count() -> int:
	var active_count = 0
	for button in last_buttons:
		if button != null:
			active_count += 1
	return active_count
