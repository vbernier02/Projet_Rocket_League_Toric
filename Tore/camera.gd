extends Camera3D

var vitesse := 30.0
var rotation_vertical := 0.0

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)  # Capture la souris

func _input(event):
	if event is InputEventMouseMotion:
		rotation_degrees.y -= event.relative.x * 0.1
		rotation_vertical -= event.relative.y * 0.1
		rotation_vertical = clamp(rotation_vertical, -89, 89)
		rotation_degrees.x = rotation_vertical

	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func _process(delta):
	var direction := Vector3.ZERO

	if Input.is_action_pressed("up_key"):
		direction -= transform.basis.z
	if Input.is_action_pressed("back_key"):
		direction += transform.basis.z
	if Input.is_action_pressed("left_key"):
		direction -= transform.basis.x
	if Input.is_action_pressed("right_key"):
		direction += transform.basis.x
	direction = direction.normalized()
	position += direction * vitesse * delta
