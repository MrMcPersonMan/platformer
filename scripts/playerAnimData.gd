extends RefCounted

class_name PlayerData


var angle:float:
	get:
		return velocity.angle() - PI/2
var magnitude:float:
	get:
		return velocity.length()
var velocity:Vector2
var collisionVel:Vector2
var rotation:float
var collided:bool = false

var collisionData:KinematicCollision2D

func rotate(myAngle:float):
	rotation += myAngle


func collision(data:KinematicCollision2D,vel:Vector2)->void:
	collided = true
	collisionData = data
	collisionVel = vel
