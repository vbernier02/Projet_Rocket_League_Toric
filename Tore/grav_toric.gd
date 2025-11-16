extends Node3D

@export var rayon_toric := 50
@export var epaisseur_toric := 15
@export var rayon_start := 1.0
@export var reduction_grav := 1.0
@export var max_acceleration := 9.81
@export var influence_min = 0.5

var a: float
var b: float

@onready var zone_grav: CollisionShape3D = $Zone_Grav

func _ready():
	configuration_zone_grav();

func configuration_redution_grav():
	var rayon_reduction_grav = rayon_start + reduction_grav
	a = (rayon_start - sqrt(0.5) * rayon_reduction_grav) / (1 - sqrt(0.5))
	b = pow(rayon_start - a, 2)

func acceleration_distance(distance: float) -> float:
	var distance_modif = max(0.001, distance - a)
	var influence = min(1, b / (distance_modif * distance_modif))
	influence = max(influence, influence_min)
	return influence * max_acceleration

func configuration_zone_grav():
	configuration_redution_grav()
	var limite_distance = 50
	(zone_grav.shape as SphereShape3D).radius = rayon_toric + epaisseur_toric + limite_distance
	
func find_surface_point(position: Vector3) -> Vector3:
	var p := global_transform.affine_inverse() * position
	return global_transform * find_surface_point_toric(p)

func find_surface_point_toric(p: Vector3) -> Vector3:
	var position_toric = Vector3(p.x, 0, p.z).normalized() * rayon_toric
	return position_toric + (p - position_toric).normalized() * epaisseur_toric

func acceleration(position: Vector3) -> Vector3:
	var point_collision := find_surface_point(position)
	var difference := point_collision - position
	var distance := difference.length()
	return difference / distance * acceleration_distance(distance)
