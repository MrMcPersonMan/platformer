extends Node

enum action { JUMP ,BOUNCE, CHARGEDJUMP}
enum inputAllowed { ALLOWED, NOT_ALLOWED, IMPOSSIBLE}

const startPos:Vector2 = Vector2(1536,1024)




func inputAction(enumInput:action)->String:
	var dict: Dictionary[action,String] = {
		action.JUMP:"jump",
		action.BOUNCE:"airBounce",
		action.CHARGEDJUMP:"super jump",
	}
	return dict[enumInput]
