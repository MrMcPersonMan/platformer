extends Resource
class_name TransitionResource

var spawnPoint:Vector2
@export var myID:int
@export_enum("up","right","down","left") var direction:int
@export var label:String
@export_group("target")
@export var spawnID:int = 1
@export_range(0,10) var roomId:int = 0
@export var external:bool = false
@export_range(0,8) var externalId:int
@export var doubleExternal:bool = false
@export_range(0,1) var doubleExternalId:int

static func default(spawnId:int = 1,roomid:int = 1,externalid:int = 1, dexternalid:int = 1)->TransitionResource:
	return TransitionResource.new(-1,-1,spawnId,roomid,externalid,dexternalid)

func _init(myid:int = -1,dir:int = -1,spawnId:int = 1,roomid:int = 1,externalid:int = -1, dexternalid:int = -1) -> void:
	myID = myid
	direction = dir
	spawnID = spawnId
	roomId = roomid
	externalId = externalid
	doubleExternalId = dexternalid
	return

func _to_string() -> String:
	return "level data:%s %s, target Id:%s targetRoom: %s my ID: %s" % [label,self.get_instance_id(),spawnID,roomId,myID]

func setup()->void:
	if not external:
		externalId = -1
	if not doubleExternal:
		doubleExternalId = -1
