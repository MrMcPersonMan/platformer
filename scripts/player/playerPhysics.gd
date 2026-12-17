#region setup
extends State_Machine
class_name PhysicsManager

@export var body:CharacterBody2D

static var hSpeed = 8000
static var jumpSpeed = -600
static var gravity = 1000
static var downGravity = 2000
static var maxSpeed = 600
static var bouncyness = 0.7
static var up_direction = Vector2(0,-1)

var animData:PlayerData

var input:Callable

var collisionData:KinematicCollision2D
var switchJumpTime:float = 0
var abilities:Dictionary = {"dJump":false,"sJump":true,"cJump":false}
var usedDoubleJump := false
var usedSwitchJump := false
var onFloorTime:float = 0
var onFloor := false
var velocity:Vector2 = Vector2.ZERO:
	set(value):
		D.p(self,"velocity is now: ",value)
		velocity = value
	get():
		D.p(self,"outputting velocity as: ",velocity)
		return velocity
signal action
@warning_ignore("unused_signal")
signal data(anim:PlayerData)
@warning_ignore("unused_signal")
signal actionAllowedChanged(data:Dictionary[Data.action,Data.inputAllowed])
#endregion

#region calc
static func _getDirection() -> Vector2:
	return Vector2(Input.get_axis("left","right"),Input.get_axis("up","down"))

static func _calcJumpSpeed(vel:Vector2)->float:
	return jumpSpeed * (1 + clampf(absf(vel.x/(maxSpeed*3)),0,1))

static func _calcNewHVel(direction:Vector2,delta)->float:
	return direction.x * hSpeed * delta

static func _calcDownAccel(vel:Vector2)->float:
	return downGravity if _quickDown(vel) else gravity
#endregion

#region calc bool (can)
func _canSJump()->bool:
	return Input.is_action_just_pressed("airBounce") \
	and abilities["sJump"] \
	and not usedSwitchJump \
	and abs(velocity.x) > 200

func _canDJump()->bool:
	return abilities["dJump"] and not usedDoubleJump

static func _quickDown(vel:Vector2)->bool:
	return Input.is_action_pressed("down") and vel.y > 0
	
func _updateHVel(newVel:float)->bool:
	return absf(newVel) <= maxSpeed or absf(newVel) < absf(velocity.x)

#endregion

#region mutational
func handleSJump()->void:
	if not _canSJump():
		return
		
	usedSwitchJump = true
	action.emit(Data.action.BOUNCE)
	velocity.x *= -2
	velocity.y = min(jumpSpeed,velocity.y + jumpSpeed)
	switchJumpTime = 0

func handleFriction()->void:
	if onFloor:
		velocity *= 0.9

func handleJump()->void:
	if not input.call(Data.action.JUMP):
		return
	
	print("exucuting jumping")
	action.emit(Data.action.JUMP)
	velocity.y = PhysicsManager._calcJumpSpeed(velocity)
	return
		
	#if _canDJump():
	#	usedDoubleJump = true
	#	velocity.y = jumpSpeed
	#	action.emit(Data.action.JUMP)

func handleHorizontalSpeed(newVel:float)->void:
	if not switchJumpTime >= 0.2:
		return

	if _updateHVel(newVel):
		velocity.x = newVel

func calcVel(delta) -> Vector2:
	
	handleJump()
	
	var direction:Vector2 = _getDirection()
	var newHVel = velocity.x + PhysicsManager._calcNewHVel(direction,delta)
	handleHorizontalSpeed(newHVel)
			
	handleFriction()
	
	handleSJump()
	
	
	velocity.y += PhysicsManager._calcDownAccel(velocity) * delta
	
	return velocity

func updateFloorTime(delta):
	switchJumpTime += delta
	if onFloor:
		usedDoubleJump = false
		usedSwitchJump = false
		onFloorTime = 0
	else:
		onFloorTime += delta
	
func teleportTo(_pos:Vector2):
	velocity = Vector2.ZERO

#endregion

func setStateObject(state:State,...args):
	D.pForce(self,"setting state to ",state)
	super(state,args)
