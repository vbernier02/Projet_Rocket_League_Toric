extends VehicleBody3D

@onready var boost_bar = $boost_ui/boost_bar
@onready var boost_particles = $boost_particles
@onready var balance_point: BalancePointRigid = $BalancePoint
@onready var camera: Camera = $Camera

var jump_timer
const MAX_STEER = 0.4
const ENGINE_POWER = 500

const JUMP_FORCE = 2500
const RAY_LENGTH = 0.5
const boost_force = 1.5
const max_boost = 100
const FLIP_TORQUE = 1000

var boost = 30
var boost_ui
var is_grounded = false
var slide_steering = 0.0
var SLIDE_MAX_STEER = 1.0
var SLIDE_RETURN_SPEED = 5.0
var has_flipped = false

var infinite_boost = false

func _ready() :
	boost_ui = get_node("boost_ui/boost_bar")

func _physics_process(delta):
	is_grounded = check_is_grounded()
	
	if is_grounded:
		has_flipped = false
	
	apply_central_force(balance_point.acceleration * mass)
	camera.voiture_origin = balance_point.global_transform.origin
	camera.voiture_down = balance_point.bas
	
	#touches right = D, left = Q ou A
	steering = move_toward(steering, Input.get_axis("right", "left") * MAX_STEER , delta * 20)
	#touches back = S, forward = Z ou W
	engine_force = Input.get_axis("back", "forward") * ENGINE_POWER
	#touches brake = X ou R 
	if Input.is_action_pressed("brake"):
		brake = 50
	else :
		brake = 0
	
	#touche jump = espace
	if is_grounded && Input.is_action_just_pressed("jump"):
		apply_impulse(global_transform.basis.y * JUMP_FORCE)
	
	if not is_grounded:
		var air_rotation_speed = 5
		
		if Input.is_action_pressed("forward"):
			apply_torque_impulse(transform.basis.z * air_rotation_speed)
		elif Input.is_action_pressed("back"):
			apply_torque_impulse(transform.basis.z * -air_rotation_speed)
		
		#touche roll_right = souris clic droit
		if Input.is_action_pressed("roll_right"):
			apply_torque_impulse(transform.basis.x * air_rotation_speed)
		#touche roll_left = souris clic gauche
		elif Input.is_action_pressed("roll_left"):
			apply_torque_impulse(transform.basis.x * -air_rotation_speed)
			
		if Input.is_action_pressed("left"):
			apply_torque_impulse(transform.basis.y * air_rotation_speed)
			
		elif Input.is_action_pressed("right"):
			apply_torque_impulse(transform.basis.y * -air_rotation_speed)
			
		if Input.is_action_just_pressed("jump") && not has_flipped:
			var input_axis = Vector2(
				Input.get_action_strength("right") - Input.get_action_strength("left"),
				Input.get_action_strength("forward") - Input.get_action_strength("back")
			)

			if input_axis.length() > 0.1:
				var dir = input_axis.normalized()

				var z_torque = transform.basis.z * (FLIP_TORQUE * -dir.y)
				var x_torque = transform.basis.x * (FLIP_TORQUE/3 * dir.x)

				var combined_torque = z_torque + x_torque

				apply_torque_impulse(combined_torque)
				has_flipped = true
			else :
				apply_impulse(global_transform.basis.y * JUMP_FORCE/2)
		
	#touche boost = shift
	if Input.is_action_pressed("boost") &&  Input.is_action_pressed("forward") && boost > 0:
		if infinite_boost == false :
			boost = clamp(boost - delta * 20, 0, max_boost)
		engine_force = Input.get_axis("back", "forward") * ENGINE_POWER * boost_force
		boost_bar.value = boost
		if not boost_particles.emitting:
			boost_particles.emitting = true
	else:
		if boost_particles.emitting:
			boost_particles.emitting = false
			
	#touches slide = E ou F
	if Input.is_action_pressed("slide"):
		if Input.is_action_pressed("left"):
			slide_steering = move_toward(slide_steering, SLIDE_MAX_STEER, delta * 50)
		elif Input.is_action_pressed("right"):
			slide_steering = move_toward(slide_steering, -SLIDE_MAX_STEER, delta * 50)
		else:
			slide_steering = move_toward(slide_steering, 0, delta * SLIDE_RETURN_SPEED)
		
		steering = slide_steering
	else:
		slide_steering = move_toward(slide_steering, 0, delta * SLIDE_RETURN_SPEED)
		steering = move_toward(steering, Input.get_axis("right", "left") * MAX_STEER, delta * 10)
	
func _process(_delta):
	if boost < max_boost:
		boost_bar.value = boost
	
func check_is_grounded():
	var wheels = get_children()
	for child in wheels:
		if child is VehicleWheel3D:
			if not child.is_in_contact():
				return false
	return true 

func add_boost(boost_type):
	match boost_type:
		"small":
			boost = clamp(boost + 12, 0, max_boost)
		"big":
			boost = clamp(boost + 100, 0, max_boost)
	boost_bar.value = boost
