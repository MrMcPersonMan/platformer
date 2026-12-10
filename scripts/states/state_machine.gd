class_name State_Machine
extends Node

signal changedState
@export var currentState:State
@export var runningProcess:bool = true

@export_enum("process","physics process") var type:int

@warning_ignore("shadowed_variable_base_class")
func add_state(name:String = "",process:Callable = Callable(),start:Callable = Callable(),end:Callable = Callable())->State:
	var newState:State = State.new(name,process,start,end)
	add_child(newState)
	return newState

func setState(state:String,...args:Array):
	setStateObject(getStateByName(state),args)

func setStateObject(state:State,...args:Array):
	var oldState := currentState
	currentState = state
	oldState._stop()
	currentState._begin(args)
	changedState.emit()

func _process(_delta: float) -> void:
	if not runningProcess:
		return
	if type != 0:
		return
	runStateProcess()

func runStateProcess()->void:
	if not currentState:
		printerr("no state selected for ",self)
		D.p(self,currentState)
		return
	if not currentState.process:
		#printerr("no procces callable for ",currentState)
		return
	currentState.process.call()

		
func _physics_process(_delta: float) -> void:
	if not runningProcess:
		return
	if type != 1:
		return
	runStateProcess()


func getStateByName(theName:String)->State:
	for child in get_children():
		if child is State:
			D.pForce(self,"comparing ",theName," and ",child.myName)
			if child.myName == theName:
				return child
	printerr("noStateFound")
	return State.new()

func next():
	pass
