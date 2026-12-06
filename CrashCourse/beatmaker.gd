extends Area3D
class_name BeatButton3D

signal activated(button)

var is_active := false

@onready var button_mesh: MeshInstance3D = $ButtonMesh

func set_active(value: bool):
	is_active = value
	update_visual()

func update_visual():
	var material = StandardMaterial3D.new()

	if is_active:
		material.albedo_color = Color.GREEN
		material.emission_enabled = true
		material.emission = Color.GREEN
	else:
		material.albedo_color = Color.DARK_GRAY

	button_mesh.material_override = material

func activate():
	activated.emit(self)
