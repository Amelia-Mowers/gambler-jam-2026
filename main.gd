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

func move_location(name: String):
	for n in %Location.get_children():
		n.queue_free()
	
	var new_scene = load("res://locations/" + name + ".tscn").instantiate()
	
	%Location.add_child(new_scene)
