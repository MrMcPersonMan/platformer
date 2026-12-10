extends CharacterBody2D

class_name Player
@export var physics:PhysicsManager 
@export var health:HealthManager 
@export var animator:PlayerAnimator 
@export var camera: Camera2D
@export var ray:RayCast2D



func _ready() -> void:
	Global.player = self
	SignalBus.tpPlayer.connect(teleportTo)
	health.respawn.connect(respawn)
	physics.action.connect(animator.runAction)
	physics.data.connect(animator.animatePlayer)
	teleportTo(Data.startPos)


func respawn(pos:Vector2):
	var callable:Callable = teleportTo.bind(pos)
	SignalBus.transition.emit("respawn",callable)



func teleportTo(pos:Vector2):
	physics.teleportTo(pos)
	camera.tp(pos)
	position = pos

func update_checkpoint(pos:Vector2)->void:
	health.updateCheckpoint(pos)
