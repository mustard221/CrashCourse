extends Node3D

var tempo_bpm: float = 120.0
var min_tempo: float = 60.0
var max_tempo: float = 180.0

var loop_beats: Array[float] = []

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
	print("AudioManager ready: ", audio_players)
	for row in range(timers.size()):
		loop_beats.append(
			timers[row].wait_time * tempo_bpm / 60.0
		)
		timers[row].timeout.connect(_on_loop_timeout.bind(row))

	for fill in progress_bars:
		if fill and fill.mesh is BoxMesh:
			fill.set_meta("max_scale_x", fill.scale.x)

			var half_width = fill.mesh.size.x * fill.scale.x / 2.0
			fill.set_meta("left_edge_x", fill.position.x - half_width)

func set_master_volume(value: float):
	if audio_players == null:
		return
	value = clampf(value, 0.0, 1.0)
	var volume_db = -80.0
	if value > 0.0:
		volume_db = lerpf(-45.0, 0.0, value)
	for row in audio_players:
		for player in row:
			if is_instance_valid(player):
				player.volume_db = volume_db

func set_tempo(new_tempo: float):
	tempo_bpm = clampf(new_tempo, min_tempo, max_tempo)
	for row in range(timers.size()):
		timers[row].wait_time = loop_beats[row] * 60.0 / tempo_bpm
		if active_players[row] != null:
			timers[row].start()


func _process(_delta):
	for row in range(timers.size()):
		var timer = timers[row]
		var fill = progress_bars[row]
		if not fill:
			continue
		if timer.is_stopped():
			fill.scale.x = 0.0
			continue
		var progress = 1.0 - (timer.time_left / timer.wait_time)
		progress = clampf(progress, 0.0, 1.0)
		var max_scale = fill.get_meta("max_scale_x", fill.scale.x)
		fill.scale.x = max_scale * progress
		var half_width = fill.mesh.size.x * max_scale / 2.0
		fill.position.x = fill.get_meta("left_edge_x", fill.position.x) - half_width


func play_row(row: int, button_index: int):
	stop_row(row)
	var player = audio_players[row][button_index]
	active_players[row] = player
	player.play()
	timers[row].start()

func stop_row(row: int):
	timers[row].stop()
	if active_players[row] != null:
		active_players[row].stop()
	active_players[row] = null

func _on_loop_timeout(row: int):
	if active_players[row] != null:
		active_players[row].play()
