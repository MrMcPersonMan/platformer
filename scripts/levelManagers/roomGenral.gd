extends Node2D
class_name RoomGenral

var Id:int 

var innerRoomNode:Room
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Id = int(name.get_slice("_",2))
	for node in get_children():
		if node is Room:
			innerRoomNode = node
			break

func disable():
	hide()
	for child:Transition in $transitions.get_children():
		child.set_deferred("monitoring",false)
		child.set_deferred("monitorable",false)
	for child in get_children():
		if child is Respawn or child is Hazard or child is Damager:
			child.set_deferred("monitoring",false)
			child.set_deferred("monitorable",false)
	$TileMapLayer.enabled = false

func enable():
	show()
	for child:Transition in $transitions.get_children():
		child.set_deferred("monitoring",true)
		child.set_deferred("monitorable",true)
	for child in get_children():
		if child is Respawn or child is Hazard or child is Damager:
			child.set_deferred("monitoring",true)
			child.set_deferred("monitorable",true)
	$TileMapLayer.enabled = true



func getSpawnPos(spawnID:int)->Vector2:
	var transitionNode:Transition = $transitions.get_child(spawnID-1)
	return transitionNode.getSpawnPoint()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func getScreenBounds()->Rect2:
	return innerRoomNode.getScreenBounds()
