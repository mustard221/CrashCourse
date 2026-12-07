extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var dialog_player = $"../DialogPlayer"

const IDLE = "mixamo_com"
const TALKING = "talking/talking"
const DANCING = "dancing/dance"

func _ready() -> void:
	dialog_player.signal_event.connect(_on_dialogue_signal)

func play_idle():
	animation_player.play(IDLE)

func play_talking():
	animation_player.play(TALKING)

func play_dancing():
	animation_player.play(DANCING)

func _on_dialogue_signal(signal_id: String, args: Array):
	match signal_id:
		"ALIEN_TALKING":
			play_talking()
		"ALIEN_IDLE":
			play_idle()
		"ALIEN_DANCING":
			play_dancing()
