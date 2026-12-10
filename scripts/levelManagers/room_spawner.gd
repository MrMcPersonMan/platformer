extends Node2D
class_name RoomSpawner

var startPos = Vector2(0,0)

var paths:Dictionary
var previusNode:PackedScene
var currentNode:PackedScene
var previusName:String
var GexternalID:int:
	get():
		return Global.externalID
	set(value):
		Global.externalID = value
var GdExternalID:int:
	get():
		return Global.dExternalID
	set(value):
		Global.dExternalID = value
var GroomID:int:
	get():
		return Global.roomID
	set(value):
		Global.roomID = value
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	getLevelFiles()
	D.p(self,paths)
	Global.roomSpawner = self
	SignalBus.playerMove.connect(playerMove)
	setupLevel(loadLevel(TransitionResource.default()),1)

func getLevelFiles()->void:
	var dir := DirAccess.open("res://scenes/roomScenes/")
	dir.list_dir_begin()
	for file: String in dir.get_files():
		paths[file] = (dir.get_current_dir() + "/" + file)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func getRoom(roomID:int)->RoomGenral:
	return get_children()[0].get_child(roomID-1)

func playerMove(resource:TransitionResource):
	var newRoom:RoomGenral
	D.p(self,resource)
	if resource.externalId != -1:
		newRoom = setupLevel(loadLevel(resource),resource.roomId)
	else:
		getRoom(GroomID).disable()
		newRoom = getRoom(resource.roomId)
		newRoom.enable()
		GroomID = resource.roomId
		Global.roomNode = newRoom
		
	var spawnPos = newRoom.getSpawnPos(resource.spawnID)
	SignalBus.tpPlayer.emit(spawnPos)

func loadLevel(resource:TransitionResource)->Node2D:
	var file:String = paths["level_%s_%s.tscn"%[resource.doubleExternalId,resource.externalId]]
	if file == previusName:
		currentNode = previusNode
	else:
		currentNode = load(file)
	var newNode:Node2D = currentNode.instantiate()
	previusNode = currentNode
	previusName = file
	if len(get_children()) != 0:
		get_child(0).queue_free()
	add_child(newNode)
	return newNode

func setupLevel(level:Node2D,roomId:int)->RoomGenral:
	var newRoom:RoomGenral
	GroomID = roomId
	for child:RoomGenral in level.get_children():
		if child.Id == roomId:
			newRoom = child
			Global.roomNode = child
		else:
			child.disable()
	return newRoom
