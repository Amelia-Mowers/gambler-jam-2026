extends HBoxContainer

var die_prefab

func _enter_tree() -> void:
	die_prefab = get_node("Die")
	die_prefab.hide()
	remove_child(die_prefab)
	
func roll(num):
	for n in get_children():
		n.queue_free()
		
	var i = 0
	while i < num:
		var new_die = die_prefab.duplicate()
		new_die.value = randi_range(1,6)
		new_die.show()
		add_child(new_die)
		if new_die.value == 6:
			i = i - 1
		i = i + 1
		print(i)

func get_selected() -> Array[int]:
	var out: Array[int] = []
	
	for n in get_children():
		if n.button_pressed == false:
			out.append(n.value)
		
	return out
