class_name Camera
extends Node3D

var voiture_down: Vector3 = Vector3.DOWN
var voiture_origin: Vector3 = Vector3.ZERO
var adjustement_par_s = 0.1

func _ready () -> void:
	set_as_top_level(true)

func _physics_process(delta: float) -> void:
	transform.origin = transform.origin.lerp(voiture_origin, delta * 50)
	var camera_down := -transform.basis.y
	var ortho_vector = voiture_down.cross(camera_down).normalized()
	if not ortho_vector.is_normalized():
		return
	var angle = min(-adjustement_par_s * delta, (-voiture_down.angle_to(camera_down)))
	transform.basis = transform.basis.rotated(ortho_vector, angle)
