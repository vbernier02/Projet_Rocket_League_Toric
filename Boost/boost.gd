extends Area3D

@onready var mesh = $MeshInstance3D
@onready var collision = $CollisionShape3D
@onready var timer = Timer.new()


const boost = 20

var respawn_time = 5
var boost_type := "small"
var spawn_position = Vector3.ZERO


func _ready():
	update_appearance()
		
func update_appearance():
	match boost_type:
		"small":
			respawn_time = 5
			mesh.material_override = preload("res://Materiaux/small_boost.tres")
		"big":
			respawn_time = 10
			mesh.material_override = preload("res://Materiaux/big_boost.tres")

func _on_body_entered(body):
	if body.is_in_group("Player"):
		if body.has_method("add_boost"):
			body.add_boost(boost_type)
		if get_parent().has_method("respawn_boost"):
			get_parent().respawn_boost(respawn_time, spawn_position, boost_type)
		queue_free()
