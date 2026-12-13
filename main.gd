extends Node3D

var current_location = ""

enum Keys {
	GLUTTONY,
	HERESY,
	VIOLENCE
}
var aquired_keys: Array[Keys] = []

func locked(reqs: Array) -> bool:
	var out = false
	for r in reqs:
		if not aquired_keys.has(r):
			out = true
	return out

func add_key(key: Keys):
	aquired_keys.append(key)

func check() -> bool:
	%DialogueBalloon.hide()
	%Check.show()
	%Check.start()
	
	var result = await %Check.check_finished
	
	%DialogueBalloon.show()
	%Check.hide()
	
	return result

func move_location(id: String):
	if current_location == id:
		move_camera("start")
		return
		
	var new_scene = load("res://locations/" + id + ".tscn").instantiate()
	
	%DialogueBalloon.hide()
	%Transition.fade_out_start()
	await %Transition.fade_out_finished
	
	for n in %LocationContainer.get_children():
		%LocationContainer.remove_child(n)
		n.queue_free()

	%LocationContainer.add_child(new_scene)
	current_location = id
	
	%Transition.fade_in_start()
	await %Transition.fade_in_finished
	
	%DialogueBalloon.show()
	
func move_camera(id: String):
	%DialogueBalloon.hide()
	
	%LocationContainer.move_camera_start(id)
	await %LocationContainer.move_camera_finished
	
	%DialogueBalloon.show()
	
func credits():
	%DialogueBalloon.hide()
	%Credits.show()
	
	
