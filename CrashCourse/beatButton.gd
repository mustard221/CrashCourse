extends XRToolsInteractableArea
class_name BeatButton3D

signal activated(button)

var is_active := false

@onready var button_mesh: MeshInstance3D = $ButtonMesh

func _ready():
	pointer_event.connect(_on_pointer_event)
	input_event.connect(_on_input_event)
	original_scale = scale
	update_visual()

func _on_input_event(
	camera: Camera3D,
	event: InputEvent,
	event_position: Vector3,
	normal: Vector3,
	shape_idx: int
):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			activate()

func activate():
	activated.emit(self)

func set_active(value: bool):
	is_active = value
	update_visual()

func update_visual():
	var material := StandardMaterial3D.new()

	if is_active:
		material.albedo_color = Color.GREEN
		material.emission_enabled = true
		material.emission = Color.GREEN
	else:
		material.albedo_color = Color.DARK_GRAY

	button_mesh.material_override = material

var original_scale: Vector3

func _on_pointer_event(event):
	if event.event_type == XRToolsPointerEvent.Type.PRESSED:
		activate()
