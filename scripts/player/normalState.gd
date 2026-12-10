@warning_ignore_start("missing_tool")
extends State

var physics:PhysicsManager
var body:Player

var velocity:Vector2:
	set(value):
		physics.velocity = velocity
	get():
		return physics.velocity

func _ready() -> void:
	super()
	physics = get_parent()
	body = physics.body

func defaultProcess() -> void:
	var delta = get_physics_process_delta_time()
	physics.animData = PlayerData.new()
	physics.velocity = physics.calcVel(delta)
	physics.collisionData = body.move_and_collide(velocity * delta)
	if abs(velocity.y) <= 5:
		velocity.y = 0
	if physics.collisionData:
		D.p(self,"setting state to bouncein")
		physics.setState("bouncing")
		return
	floorTime()
	
	if physics.onFloor:
			physics.animData.rotate(velocity.x * delta /300)
	physics.animData.velocity = velocity
	
	physics.data.emit(physics.animData)

func floorTime()->void:
	physics.updateFloorTime(get_physics_process_delta_time())
