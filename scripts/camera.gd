extends Marker3D

@onready var camNode : Camera3D = $PlayerCamera

# Boundaries. They need to change per map, so aren't constants
var MaxX : float = 2000
var MaxZ : float = 2000
var MaxY : float = 2000
var MinY : float = 0.5
var MaxDistToPivot : float  = 1000

# Movement
var camDirectionXZ : Vector3
var moveSpeed : float = 20
var movingLeft : bool = false
var movingRight : bool = false
var movingForward : bool = false
var movingBackward : bool = false
var rotatingLeft : bool = false
var rotatingRight : bool = false

# Raycasting
const rayLength : float = 3000

func _ready() -> void:
	updateCamDirectionXZ()

func _process(delta: float) -> void:
	moveCamera(delta)

func _unhandled_input(event: InputEvent) -> void:
	
	if event is InputEventMouseButton:
		if event.is_pressed():
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				camNode.global_position += getCamToPivotDirection()
			if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				camNode.global_position -= getCamToPivotDirection()
			# camNode.look_at(global_position)
			if event.button_index == MOUSE_BUTTON_LEFT:
				print(castClickRay(event.position))
	
	if event is InputEventKey:
		if event.is_action("left"):
			movingLeft = event.pressed
		if event.is_action("right"):
			movingRight = event.pressed
		if event.is_action("forward"):
			movingForward  = event.pressed
		if event.is_action("backward"):
			movingBackward = event.pressed
		if event.is_action("rotate_left"):
			rotatingLeft = event.pressed
		if event.is_action("rotate_right"):
			rotatingRight  = event.pressed

func moveCamera(delta : float):
	updateCamDirectionXZ()
	if movingLeft:
		position += camDirectionXZ.rotated(Vector3(0,1,0), PI/2)*camNode.position.y*moveSpeed*delta
	if movingRight:
		position += camDirectionXZ.rotated(Vector3(0,1,0), -PI/2)*camNode.position.y*moveSpeed*delta
	if movingForward: 
		position += camDirectionXZ*camNode.position.y*moveSpeed*delta
	if movingBackward:
		position -= camDirectionXZ*camNode.position.y*moveSpeed*delta
	if rotatingLeft:
		rotate(Vector3(0,1,0),0.1)
	if rotatingRight: 
		rotate(Vector3(0,1,0),-0.1)

func castClickRay(mousePos : Vector2) -> Dictionary:
	var spaceState : PhysicsDirectSpaceState3D = get_world_3d().direct_space_state
	var origin : Vector3 = camNode.project_ray_origin(mousePos)
	var end : Vector3 = origin + camNode.project_ray_normal(mousePos) * rayLength
	var query = PhysicsRayQueryParameters3D.create(origin,end)
	query.collide_with_areas = true
	var resut : Dictionary = spaceState.intersect_ray(query)
	return resut

func getCamToPivotDirection() -> Vector3:
	var vec : Vector3 = global_position - camNode.global_position
	return vec.normalized()

func updateCamDirectionXZ():
	var vec : Vector3 = getCamToPivotDirection()
	vec.y = 0
	camDirectionXZ = vec
