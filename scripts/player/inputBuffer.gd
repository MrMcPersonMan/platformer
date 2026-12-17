extends RefCounted
class_name InputBuffer

var inputAction:Data.action
var actionString:String:
	get: 
		return Data.inputAction(inputAction)
var isAllowed:Data.inputAllowed = Data.inputAllowed.IMPOSSIBLE
var timeSinceInput:int = 0
var timeSinceChange:int = 0
var buffer:int
var coyote:int

var inputReady := false

enum STATE {HANDLED,WAITING,NONE}
var bufferState = STATE.NONE
var coyoteState = STATE.NONE

var pressed:
	get:
		return Input.is_action_pressed(actionString)

signal actionPressed

static func create(action:Data.action,bufferZoneMS:int = 100,lateBufferZoneMS:int = -1) -> InputBuffer:
	
	var object:InputBuffer = InputBuffer.new()
	object.inputAction = action
	object.coyote = bufferZoneMS if lateBufferZoneMS == -1 else lateBufferZoneMS
	object.buffer = bufferZoneMS
	return object

func changeHappened(canChange:Data.inputAllowed) -> void:
	if canChange == isAllowed:
		return
	
	print(inputAction," changed status and is: ",canChange)
	
	handleChange(isAllowed,canChange)
	
	isAllowed = canChange

func handleChange(old:Data.inputAllowed,new:Data.inputAllowed) -> void:
	
	if new == Data.inputAllowed.IMPOSSIBLE:
		bufferState = STATE.NONE
		coyoteState = STATE.NONE
		return
		
	if new == Data.inputAllowed.ALLOWED:
		
		if bufferState == STATE.WAITING and (Time.get_ticks_msec() - timeSinceInput) <= buffer:
			actionPressed.emit()
			inputReady = true
			bufferState = STATE.HANDLED
			
		coyoteState = STATE.NONE
		
		
		
	elif old == Data.inputAllowed.ALLOWED and new == Data.inputAllowed.NOT_ALLOWED:
		coyoteState = STATE.WAITING 
		timeSinceChange = Time.get_ticks_msec()
		
func handleInputs()->void:
	
	if Input.is_action_just_released(actionString):
		bufferState = STATE.NONE
		
	if Input.is_action_just_pressed(actionString):
		if isAllowed == Data.inputAllowed.ALLOWED:
			bufferState = STATE.HANDLED
			actionPressed.emit()
			inputReady = true
			return
		
		if coyoteState == STATE.WAITING and (Time.get_ticks_msec() - timeSinceChange) <= coyote:
			coyoteState = STATE.HANDLED
			actionPressed.emit()
			inputReady = true
			return
		
		bufferState = STATE.WAITING
		timeSinceInput = Time.get_ticks_msec()

func getEvents()->bool:

	var output = inputReady
	if inputReady:
		print("jumping")
	inputReady = false
	
	return output
	
