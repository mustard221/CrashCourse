extends XRToolsInteractableArea

func _ready():
	pointer_event.connect(_on_pointer_event)
	
func _on_pointer_event(event):
	if event.event_type == XRToolsPointerEvent.Type.PRESSED:
		get_tree().change_scene_to_file("res://main.tscn")
