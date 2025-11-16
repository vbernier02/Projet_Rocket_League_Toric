extends Node3D

@onready var boost_scene = preload("res://Boost/boost.tscn")
@onready var boost_ui = preload("res://Boost/boost_ui.tscn").instantiate()

var boost_nodes = []

func spawn_boost_ring_torus(center, big_radius, small_radius, count):
	for i in range(count):
		var angle = TAU * i / count
		var ring_x = center.x + big_radius * cos(angle)
		var ring_z = center.z + big_radius * sin(angle)
		var ring_center = Vector3(ring_x, center.y, ring_z)
		var boost_position = ring_center + Vector3.UP * small_radius
		var boost_type = i % 2
		if boost_type == 0 :
			boost_type = "small"
		else :
			boost_type = "big"
		spawn_boost(boost_position, boost_type)
		
func _ready():
	add_child(boost_ui)
	spawn_boost_ring_torus(Vector3(0.0, 0.0, 0.0), 50.0, 16.0, 30)

func spawn_boost(pos, boost_type):
	var boost = boost_scene.instantiate()
	boost.global_position = pos
	boost.boost_type = boost_type
	boost.spawn_position = pos
	add_child(boost)
	boost.update_appearance()

func respawn_boost(delay, pos, boost_type):
	await get_tree().create_timer(delay).timeout
	spawn_boost(pos, boost_type)
