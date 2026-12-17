extends Node

var blockList := [PhysicsManager,NormalPhysicsState]

func p(object:Node,...args:Array) -> bool:
	for item in blockList:
		if is_instance_of(object,item):
			return false
	var txt := ""
	for item in args:
		txt += str(item)
		txt += " "
	print(object.name,":",getObjectType(object)," -> ",txt)
	return true

func getObjectType(object:Node)->String:
	var globalName = object.get_script().get_global_name()
	return "unnamed" if globalName == "" else globalName

func pForce(object:Node,...args:Array):
	var txt := ""
	for item in args:
		txt += str(item)
		txt += " "
	print(object.name,":",getObjectType(object)," f-> ",txt)

func setupDone():
	print("--------------")
	print("setup done")
	print("--------------")
	
func _ready() -> void:
	setupDone.call_deferred()
