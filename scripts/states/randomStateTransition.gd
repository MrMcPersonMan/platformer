extends StateTransition
class_name RandomTransition

@export var options:Dictionary[String,int]

func getTotalProbability()->int:
	var total:int = 0
	for key in options:
		var value = options[key]
		total += value
	return total

func getNextState()->String:
	var index = randi_range(0,len(options)-1)
	var runningTotal:int = 0
	for key in options:
		var value = options[key]
		if value+runningTotal > index:
			return key
		runningTotal += value
	return ""
		
