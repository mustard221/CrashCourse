extends Node

@onready var dialog_player = $"../DialogPlayer"
@onready var beatmaker: Node3D = $"../Beatmaker"
@onready var smoke_effect: GPUParticles3D = $"../SmokeEffect"

@onready var beat_highlight: Node3D = $"../Beatmaker/BeatRowHighlight"
@onready var bass_highlight: Node3D = $"../Beatmaker/BassRowHighlight"
@onready var synth_highlight: Node3D = $"../Beatmaker/SynthRowHighlight"
@onready var main_highlight: Node3D = $"../Beatmaker/MainHighlight"
@onready var dialogue_ui = $"../DialogViewport/DialogueUI"
var rhythm_lesson_played := false
var bass_lesson_played := false
var synth_lesson_played := false
var main_lesson_played := false

func _ready():
	beatmaker.hide()
	dialog_player.signal_event.connect(_on_dialogue_signal)
	hide_all_highlights()
	set_all_rows_enabled(false)

func _on_dialogue_signal(signal_id: String, args: Array):
	match signal_id:
		"REVEAL_BEATMAKER":
			reveal_beatmaker()
		"UNLOCK_BASS":
			unlock_bass()
		"UNLOCK_SYNTH":
			unlock_synth()
		"UNLOCK_MAIN":
			unlock_main()

func on_active_layer_count_changed(active_count: int):
	if active_count == 4 and main_lesson_played:
		hide_all_highlights()
	elif active_count >= 4 and not main_lesson_played:
		main_lesson_played = true
		play_lesson("MAIN_LESSON")
	elif active_count >= 3 and not synth_lesson_played:
		synth_lesson_played = true
		play_lesson("SYNTH_LESSON")
	elif active_count >= 2 and not bass_lesson_played:
		bass_lesson_played = true
		play_lesson("BASS_LESSON")
	elif active_count >= 1 and not rhythm_lesson_played:
		rhythm_lesson_played = true
		play_lesson("RHYTHM_LESSON")
		


func play_lesson(start_id: String):
	print("STARTING LESSON: ", start_id)

	var dialogue_data = load("res://Alien.tres")

	# Create a new dialogue player
	var new_player = DialogPlayer.new()

	# Copy the original DialogPlayer's Inspector settings
	new_player.vr_dialogue_panel = dialog_player.vr_dialogue_panel
	new_player._dialog_box_display_override = dialog_player._dialog_box_display_override

	# Add it to the scene
	add_child(new_player)

	# Connect lesson events
	new_player.signal_event.connect(_on_dialogue_signal)

	# Set up and start the lesson
	new_player.set_dialog(dialogue_data, start_id)
	new_player.start()


func unlock_bass():
	set_row_enabled("BassRow", true)
	hide_all_highlights()
	bass_highlight.show()

func unlock_synth():
	set_row_enabled("SynthRow", true)
	hide_all_highlights()
	synth_highlight.show()

func unlock_main():
	set_row_enabled("PadRow", true)
	hide_all_highlights()
	main_highlight.show()

func reveal_beatmaker():
	smoke_effect.restart()
	smoke_effect.emitting = true
	beatmaker.show()
	hide_all_highlights()
	beat_highlight.show()
	set_row_enabled("BeatRow", true)

func hide_all_highlights():
	beat_highlight.hide()
	bass_highlight.hide()
	synth_highlight.hide()
	main_highlight.hide()

func set_all_rows_enabled(enabled: bool):
	for row_name in ["BeatRow", "BassRow", "SynthRow", "PadRow"]:
		set_row_enabled(row_name, enabled)

func set_row_enabled(row_name: String, enabled: bool):
	var row = beatmaker.get_node(row_name)
	for button in row.get_children():
		if button.has_method("set_unlocked"):
			button.set_unlocked(enabled)
