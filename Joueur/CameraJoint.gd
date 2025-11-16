extends Node3D

@export var sensibilite_sourie := 0.05
@export var limite_verticale_camera := Vector2(-80.0, -10.0)

func _ready () -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	rotation_degrees.x = limite_verticale_camera.x / 5 * 4 + limite_verticale_camera.y / 5 * 1
		
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotation_degrees.x -= event.relative.y * sensibilite_sourie
		rotation_degrees.x = clamp(rotation_degrees.x, limite_verticale_camera.x, limite_verticale_camera.y)
		rotation_degrees.y -= event.relative.x * sensibilite_sourie
		rotation_degrees.y = wrapf(rotation_degrees.y, 0.0, 360.0)
