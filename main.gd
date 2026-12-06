extends Node3D

func check() -> bool:
	var dialogue_node = get_node("DialogueBalloon")
	var check_node = get_node("Check")
	
	dialogue_node.hide()
	check_node.show()
	check_node.start()
	
	var result = await check_node.check_finished
	
	dialogue_node.show()
	check_node.hide()
	
	return result
