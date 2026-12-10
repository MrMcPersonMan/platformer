extends AnimationPlayer
class_name PlayerAnimator

@export var sprite:Node2D
@export var rotator:Node2D
@export var speedVisualizer:Node2D

var tween:Tween
# Called when the node enters the scene tree for the first time.

func animatePlayer(data:PlayerData):
	rotator.rotate(data.rotation)
	speedVisualizer.rotation = data.angle
	speedVisualizer.scale.y = data.magnitude
	
	if data.collided:
		bounce(data.collisionData,data.collisionVel)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func runAction(action:Data.action):
	if action == Data.action.jump:
		return

func calulateTransform(normal:Vector2,velocity:Vector2)->Transform2D:
	var rotNormal:Vector2 = Vector2(normal.y,-normal.x)
	var part:Vector2 =  velocity.project(normal)
	if part.length() < 30:
		return Transform2D.IDENTITY
	var rotationMatrix = Transform2D(normal,rotNormal,Vector2.ZERO)
	var scaleMatrix = Transform2D(0.0,Vector2(0.75,1),0.0,Vector2.ZERO)
	var reverseRotation = rotationMatrix.inverse()
	var finalTransform = rotationMatrix * scaleMatrix * reverseRotation
	finalTransform.origin = -normal*12.5
	return finalTransform

func bounce(collision:KinematicCollision2D,velocity:Vector2):
	var transform:Transform2D = calulateTransform(collision.get_normal(),velocity)
	sprite.transform = transform
	if tween:
		tween.kill()
	tween = get_tree().create_tween()
	tween.tween_property(sprite, "transform", Transform2D.IDENTITY, 0.2)
	
