extends Node
class_name PlayerInput


var inputBuffers:Array[InputBuffer]


func _ready() -> void:
	
	inputBuffers.append(InputBuffer.create(Data.action.JUMP,100,100))


func doJump():
	pass
	
func _process(_delta) -> void:
	for buffer in inputBuffers:
		buffer.handleInputs()

func updateAllowed(changes:Dictionary[Data.action,Data.inputAllowed]):
	for buffer in inputBuffers:
		if buffer.inputAction in changes:
			buffer.changeHappened(changes[buffer.inputAction])

func checkInput(thing:Data.action)->bool:
	for buffer in inputBuffers:
		if buffer.inputAction == thing:
			return buffer.getEvents()
	return false
