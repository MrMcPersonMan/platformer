extends ReferenceRect

class_name Border


#@export_tool_button("generate hazard") var thing = generateHazards
func generateHazards():
	var hazard = load("res://scenes/levelItems/hazard.tscn")
	var top:Hazard = hazard.instantiate()
	var bottom:Hazard = hazard.instantiate()
	var left:Hazard = hazard.instantiate()
	var right:Hazard = hazard.instantiate()
	top.scale.x = size.x/20
	bottom.scale.x = size.x/20
	left.scale.y = size.y/20
	right.scale.y = size.y/20
	top.position = position + Vector2(size.x/2,-10)
	bottom.position = position + Vector2(size.x/2,10+size.y)
	left.position = position + Vector2(-10,size.y/2)
	right.position = position + Vector2(10 + size.x,size.y/2)
	get_parent().add_child(top)
	get_parent().add_child(bottom)
	get_parent().add_child(left)
	get_parent().add_child(right)
	if Engine.is_editor_hint():
		top.owner = get_tree().edited_scene_root
		bottom.owner = get_tree().edited_scene_root
		left.owner = get_tree().edited_scene_root
		right.owner = get_tree().edited_scene_root
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.

func getScreenBounds()->Rect2:
	return Rect2(position,size)
