@tool
extends State
class_name TimedState

@export var time:float:
	set(value):
		time = value
		if timer:
			if timer.is_stopped():
				timer.wait_time = value
			else:
				var timeLeft = timer.time_left
				timer.stop()
				if timer.wait_time-timeLeft > value:
					printerr("timer time set to less than remaining time")
					timer.timeout.emit()
				else:
					timer.start(value - timer.wait_time + timeLeft)
					timer.wait_time = value
					
			D.p(self,"timer wait time set to: ",timer.wait_time)
@export_enum("physics","process") var type = 1
@export var ignoreTimeScale:bool = false

var timer:Timer

func _begin(...args:Array):
	if timer:
		D.p(self,"--------starting timer")
		timer.start()
	else:
		D.p(self,"---------no timer")
	super(args)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	timer = Timer.new()
	add_child(timer,true,Node.INTERNAL_MODE_FRONT)
	timer.autostart = false
	timer.process_callback = type as Timer.TimerProcessCallback
	timer.wait_time = time
	timer.one_shot = true
	timer.ignore_time_scale = ignoreTimeScale
	timer.timeout.connect(next)

func next():
	D.p(self,"timer done")
	super()
