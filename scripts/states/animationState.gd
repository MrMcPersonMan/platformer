@tool
extends State
class_name AnimatedState

@export var animator:AnimationPlayer
# Called when the node enters the scene tree for the first time.
@export var startAnimation:String:
	set(value):
		startAnimation = value
		notify_property_list_changed()
@export var mainAnimation:String:
	set(value):
		mainAnimation = value
		notify_property_list_changed()
@export var loop:bool
@export_enum("process wait for start animation","process from start") var type:int

var awaitingSetup:bool = false


func _ready() -> void:
	if not animator:
		return

	animator.animation_finished.connect(animatorFinsished)
	if loop:
		animator.get_animation(mainAnimation).loop_mode = Animation.LOOP_LINEAR
	else:
		animator.get_animation(mainAnimation).loop_mode = Animation.LOOP_NONE

func animatorFinsished(animName:String):
	if animName == startAnimation:
		animator.play(mainAnimation)
		
		awaitingSetup = false
		return
	if animName == mainAnimation:
		next()

func _validate_property(property: Dictionary) -> void:
	var baseMethods:= ["processName","startName","endName"]
	var correctMethods:=["startAnimation","mainAnimation"]
	if property.name in baseMethods:
		super(property)
		return
	
	if not animator:
		return
	
	if property.name in correctMethods:
		# 1. Gather all methods belonging to this script
		var animations = animator.get_animation_list()
		

		var hint_string: String = ",".join(animations)
		
		# 3. Override the property hint to turn the String into an Enum Dropdown
		property.hint = PROPERTY_HINT_ENUM
		property.hint_string = hint_string

func _begin(..._args):
	super()
	animator.play(startAnimation)
	awaitingSetup = (type==0)
