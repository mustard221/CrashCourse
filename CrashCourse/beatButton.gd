extends XRToolsInteractableArea

signal activated(button)

var is_active := false
var is_unlocked := false
var original_scale: Vector3
var button_material: StandardMaterial3D

@export var button_colour: Color = Color.WHITE

@onready var button_mesh: MeshInstance3D = $ButtonMesh

func _ready():
	pointer_event.connect(_on_pointer_event)
	input_event.connect(_on_input_event)
	original_scale = scale
	button_material = StandardMaterial3D.new()
	button_material.albedo_color = button_colour
	button_material.metallic = 0.25
	button_material.roughness = 0.35
	button_mesh.material_override = button_material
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
	if not is_unlocked:
		return

	activated.emit(self)
func set_unlocked(value: bool):
	is_unlocked = value
	# Control XR ray interaction
	input_ray_pickable = value
	update_visual()

func set_active(value: bool):
	is_active = value
	update_visual()

func update_visual():
	if is_active:
		button_material.albedo_color = button_colour.lightened(0.3)
		button_material.emission_enabled = true
		button_material.emission = button_colour
		button_material.emission_energy_multiplier = 0.5
	elif is_unlocked:
		button_material.albedo_color = Color.DARK_GRAY
		button_material.emission_enabled = false
	else:
		button_material.albedo_color = Color(0.12, 0.12, 0.12)
		button_material.emission_enabled = false

func _on_pointer_event(event):
	if not is_unlocked:
		return
	if event.event_type == XRToolsPointerEvent.Type.PRESSED:
		activate()
