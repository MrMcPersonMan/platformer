@warning_ignore_start("missing_tool")
extends TimedState

const rad:float = 50

var ti:float = 0
var normal:Vector2
var physics:PhysicsManager
var body:Player

var velocity:Vector2:
	set(value):
		physics.velocity = value
		velocity = value
	get():
		return physics.velocity
var velicityNormalBasis:Transform2D
var tmpVel:Vector2

func calcBounceAmount(vel:float,t:float)->float:
	return 0.5*sin(2*vel/rad*t)

func _ready() -> void:
	super()
	physics = get_parent()
	body = physics.body

func bounceCollision(collisionData:KinematicCollision2D):
	normal = collisionData.get_normal()
	physics.onFloor = normal.dot(PhysicsManager.up_direction) > 0.7
	velicityNormalBasis = Transform2D( 
		velocity.project(collisionData.get_normal()),#tan
		velocity.slide(collisionData.get_normal()),#per
		Vector2()
)
	if Input.is_action_pressed("down"):
		velocity = velicityNormalBasis.y
		physics.setState("sliding")
		return
	
	velocity = velicityNormalBasis.y - (velicityNormalBasis.x * physics.bouncyness)
	body.animator.speedVisualizer.rotation = velocity.angle() - PI/2
	body.animator.speedVisualizer.scale.y = velocity.length()
	tmpVel = velicityNormalBasis.y
	physics.animData.collision(collisionData,velocity)


func getvel()->Vector2:
	return Vector2()

func calulateTransform(normal:Vector2,amount:float)->Transform2D:
	var rotNormal:Vector2 = Vector2(normal.y,-normal.x)
	var rotationMatrix = Transform2D(normal,rotNormal,Vector2.ZERO)
	var scaleMatrix = Transform2D(0.0,Vector2(1 - amount,1),0.0,Vector2.ZERO)
	var reverseRotation = rotationMatrix.inverse()
	var finalTransform = rotationMatrix * scaleMatrix * reverseRotation
	finalTransform.origin = -normal * rad * (amount)
	return finalTransform
	
	
	
func bouncing()->void:
	var delta = get_physics_process_delta_time()
	ti += delta 
	D.p(self,ti)
	var collision := body.move_and_collide(tmpVel*delta)
	body.animator.sprite.transform = calulateTransform(normal,calcBounceAmount(velicityNormalBasis.x.length(),ti))
	
	if collision:
		physics.setState("bounce2","extra params")
	else:
		pass

func calcTime()->float:
	return PI*rad/2/velicityNormalBasis.x.length()

func bounceinit():
	ti = 0
	bounceCollision(physics.collisionData)
	time = calcTime()
	D.p(self,"time: ",time)

func endFunc():
	time = 100
	body.animator.sprite.transform = Transform2D()
