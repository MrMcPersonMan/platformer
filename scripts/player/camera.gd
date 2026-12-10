extends Camera2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



func tp(_pos:Vector2):
	call_deferred("reset_smoothing")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Global.roomNode:
		var bounds:Rect2 = Global.roomNode.getScreenBounds()
		@warning_ignore("narrowing_conversion")
		limit_top = bounds.position.y
		@warning_ignore("narrowing_conversion")
		limit_left = bounds.position.x
		@warning_ignore("narrowing_conversion")
		limit_bottom = bounds.end.y
		@warning_ignore("narrowing_conversion")
		limit_right = bounds.end.x
	else:
		push_warning("no bounds")
