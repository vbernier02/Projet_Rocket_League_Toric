extends RigidBody3D

@onready var _balance_point: BalancePointRigid = $BalancePoint

func _physics_process(_delta: float) -> void:
	apply_central_force(_balance_point.acceleration * mass)
