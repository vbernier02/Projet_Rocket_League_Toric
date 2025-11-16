class_name BalancePointRigid extends Node3D

var force_array: Array = []

var acceleration: Vector3 = Vector3.ZERO
var acceleration_force: float = 0.0
var bas: Vector3 = Vector3.ZERO
var haut: Vector3 = Vector3.ZERO

func _physics_process(_delta):
	acceleration = Vector3.ZERO
	for force in force_array:
		acceleration += force.acceleration(global_transform.origin)

	acceleration_force = acceleration.length()
	if acceleration_force > 0:
		bas = acceleration / acceleration_force
	else:
		bas = Vector3.ZERO

	haut = -bas

func _on_BalancePoint_area_entered(area):
	force_array.append(area)

func _on_BalancePoint_area_exited(area):
	force_array.erase(area)
