extends Area2D
class_name Transition

@export var resource:TransitionResource
@export var spawnPoint:Node2D





# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	resource.spawnPoint = spawnPoint.position
	resource.setup()
	area_entered.connect(collided)

func collided(Area:Area2D):
	if Area.get_parent() is not Player:
		D.p(self,"collided with non player")
		return
	D.p(self,"changing rooms")
	SignalBus.playerMove.emit(resource)
func getSpawnPoint()->Vector2:
	return spawnPoint.position	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
