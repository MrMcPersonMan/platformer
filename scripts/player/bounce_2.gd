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


func _ready() -> void:
	super()
	physics = get_parent()
	body = physics.body

	if Input.is_action_pressed("down"):
		physics.setState("sliding")
		return
	

	body.animator.speedVisualizer.rotation = velocity.angle() - PI/2
	body.animator.speedVisualizer.scale.y = velocity.length()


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




func bounceinit(...args):
	D.p(self,"state started with params: ",args)

func endFunc():
	time = 100
	body.animator.sprite.transform = Transform2D()
