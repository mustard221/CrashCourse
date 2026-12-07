extends Node3D

@onready var timers = [
	$Timer_Beat,
	$Timer_Bass,
	$Timer_Synth,
	$Timer_Pad
]

@onready var audio_players = [
	[$Beat1, $Beat2, $Beat3, $Beat4],
	[$Bass1, $Bass2, $Bass3, $Bass4],
	[$Synth1, $Synth2, $Synth3, $Synth4],
	[$Pad1, $Pad2, $Pad3, $Pad4]
]

@onready var progress_bars = [
	$"../Beatmaker/LoopIndicators/BeatProgress/BarFill",
	$"../Beatmaker/LoopIndicators/BassProgress/BarFill",
	$"../Beatmaker/LoopIndicators/SynthProgress/BarFill",
	$"../Beatmaker/LoopIndicators/PadProgress/BarFill"
]

var active_players = [null, null, null, null]

func _ready():
	for row in range(timers.size()):
		timers[row].timeout.connect(_on_loop_timeout.bind(row))
	for fill in progress_bars:
		fill.set_meta("max_scale_x", fill.scale.x)
		var half_width = fill.mesh.size.x * fill.scale.x / 2.0
		fill.set_meta("left_edge_x", fill.position.x - half_width)



func _process(_delta):
	for row in range(timers.size()):
		var timer = timers[row]
		var fill = progress_bars[row]

		if timer.is_stopped():
			fill.scale.x = 0.0
			continue

		var progress = 1.0 - (timer.time_left / timer.wait_time)
		progress = clampf(progress, 0.0, 1.0)

		# Preserve the original scale
		var max_scale = fill.get_meta("max_scale_x", fill.scale.x)
		fill.scale.x = max_scale * progress

		var half_width = fill.mesh.size.x * max_scale / 2.0
		fill.position.x = fill.get_meta("left_edge_x", fill.position.x) - half_width


# Starts a sound immediately and resets its row's timer.
func play_row(row: int, button_index: int):
	stop_row(row)

	var player = audio_players[row][button_index]

	active_players[row] = player
	player.play()

	timers[row].start()



# Stops the sound and timer for one row.
func stop_row(row: int):
	timers[row].stop()

	if active_players[row] != null:
		active_players[row].stop()

	active_players[row] = null


func _on_loop_timeout(row: int):
	if active_players[row] != null:
		active_players[row].play()
