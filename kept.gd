extends HBoxContainer

var die_prefab

func _enter_tree() -> void:
	die_prefab = get_node("Die")
	die_prefab.hide()
	remove_child(die_prefab)
	
func clear():
	for n in get_children():
		n.queue_free()

func add_kept(new: Array[int]):
	for n in new:
		var new_die = die_prefab.duplicate()
		new_die.value = n
		new_die.show()
		add_child(new_die)
		
func get_kept() -> Array[int]:
	var out: Array[int] = []
	
	for n in get_children():
		out.append(n.value)
		
	return out
