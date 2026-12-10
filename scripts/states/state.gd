@icon("res://assets/art/state.png")
@tool
extends Node
class_name State

var initName:String 
var process:Callable = Callable()
var start:Callable = Callable()
var end:Callable = Callable()
var scriptSpawned:bool = false
var myName:String = ""
@export var scriptNode:Node:
	set(value):
		if scriptNode == value:
			return
		scriptNode = value
		notify_property_list_changed() 
@export var processName:String:
	set(value):
		processName = value
		notify_property_list_changed()
@export var startName:String:
	set(value):
		startName = value
		notify_property_list_changed()
@export var endName:String:
	set(value):
		endName = value
		notify_property_list_changed()
@export var onFinish:StateTransition

@export_tool_button("reload") var button = _reload


func _to_string() -> String:
	return "<State:" + name + ">"


func _reload()->void:
	call_deferred("notify_property_list_changed")
	D.p(self,"reloading")
	
func _init(newName:String="",newProcess:Callable = Callable(),newStart:Callable = Callable(),newEnd:Callable = Callable()):
	initName = newName
	process = newProcess
	start = newStart
	end = newEnd
	
func _validate_property(property: Dictionary) -> void:
	D.p(self,"validating")
	if not is_inside_tree():
		D.p(self,"ghost node")
		return
	
	var correctMethods:= ["processName","startName","endName"]
	if property.name in correctMethods:
		#D.p(self,"validating",property.name," node:",self)
		var methods: Array[String] = []
		
		if not is_instance_valid(scriptNode) or not is_instance_valid(scriptNode.get_script()):
			D.p(self,"invalid instance vvv")
			D.p(self,self,scriptNode)
			print_stack()

			return
		D.p(self,"valid instance validating")
		for method_info in scriptNode.get_script().get_script_method_list():
			var method_name: String = method_info.name
			if not method_name.begins_with("_") and not method_name.begins_with("@"):
				methods.append(method_name)
		

		var hint_string: String = ",".join(methods)
		
		property.hint = PROPERTY_HINT_ENUM
		property.hint_string = hint_string

func _ready() -> void:
	if initName != "":
		myName = initName
	else:
		myName = name
	if not processName.is_empty():
		process = Callable(scriptNode, processName)
		D.p(self,"procces name set setting process to ",process)
	if not startName.is_empty():
		start = Callable(scriptNode, startName)
	if not endName.is_empty():
		end = Callable(scriptNode, endName)

func _begin(...args:Array):
	if start:
		if start.get_argument_count() >= 1:
			start.call(args) 
		start.call()
	process_mode = Node.PROCESS_MODE_PAUSABLE

func _stop():
	if end:
		end.call()
	process_mode = Node.PROCESS_MODE_DISABLED

func next():
	if not is_inside_tree():
		return
	var parent:State_Machine = get_parent()
	if onFinish:
		var nextState:String = onFinish.getNextState()
		parent.setState(nextState)
	else:
		parent.nect()
