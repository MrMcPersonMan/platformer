extends CanvasLayer

var tempCallable:Callable
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.transition.connect(transition)

func updatelevel()->void:
	if tempCallable:
		tempCallable.call()

func transition(type:String,...args:Array):
	if type == "respawn":
		get_tree().paused = true
		tempCallable = args[0]
		$AnimationPlayer.play("respawn")
	else:
		D.p(self,"unkown type")

func unpause()->void:
	get_tree().paused=false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
