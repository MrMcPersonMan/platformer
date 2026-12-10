extends Node2D
class_name Room
var border:Border

@export var roomID:int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for node in get_children():
		if node is Border:
			border = node
			break
	border.generateHazards()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func getScreenBounds()->Rect2:
	return border.getScreenBounds()
