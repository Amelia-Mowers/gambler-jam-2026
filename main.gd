extends Node3D

func check() -> bool:
	%DialogueBalloon.hide()
	%Check.show()
	%Check.start()
	
	var result = await %Check.check_finished
	
	%DialogueBalloon.show()
	%Check.hide()
	
	return result

func move_location(name: String):
	var new_scene = load("res://locations/" + name + ".tscn").instantiate()
	
	%DialogueBalloon.hide()
	%Transition.fade_out_start()
	await %Transition.fade_out_finished
	
	for n in %Location.get_children():
		n.queue_free()
	
	%Location.add_child(new_scene)
	
	%Transition.fade_in_start()
	await %Transition.fade_in_finished
	
	%DialogueBalloon.show()
