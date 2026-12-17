@warning_ignore_start("missing_tool")
extends State
class_name NormalPhysicsState

var physics:PhysicsManager
var body:Player

var velocity:Vector2:
	set(value):
		physics.velocity = value
	get():
		return physics.velocity

func changeSignalDict(action:Data.action,allowed:Data.inputAllowed) -> Dictionary[Data.action,Data.inputAllowed]:
	return {action:allowed}

func bounce(collisionData:KinematicCollision2D) -> void:
	physics.actionAllowedChanged.emit(changeSignalDict(Data.action.JUMP,Data.inputAllowed.ALLOWED))
	physics.actionAllowedChanged.emit(changeSignalDict(Data.action.JUMP,Data.inputAllowed.NOT_ALLOWED))
	var normal = collisionData.get_normal()
	var newVel = velocity - (velocity.dot(normal)) * (1+physics.bouncyness) * normal
	D.p(self,"bouncing, changing vel from ",velocity," to ",newVel)
	velocity = newVel
	var remainder = collisionData.get_remainder() - (collisionData.get_remainder().dot(normal)) * (1+physics.bouncyness) * normal
	D.p(self,"remaining distance was ",collisionData.get_remainder()," now ",remainder)
	body.move_and_collide(remainder)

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
		bounce(physics.collisionData)
	floorTime()
	
	if physics.onFloor:
			physics.animData.rotate(velocity.x * delta /300)
	physics.animData.velocity = velocity
	
	physics.data.emit(physics.animData)

func floorTime()->void:
	physics.updateFloorTime(get_physics_process_delta_time())
