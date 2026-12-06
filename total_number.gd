extends Label

var hand
var kept

func _enter_tree() -> void:
	hand = get_node("../Hand")
	kept = get_node("../Kept")
	
func _process(delta: float) -> void:
	var running_total_arr = hand.get_selected() + kept.get_kept()
	
	var running_total = 0
	
	for i in running_total_arr:
		running_total += i
	
	text = str(running_total)
	
	if running_total < 11:
		add_theme_color_override("font_color", Color.WHITE)
	elif running_total == 11:
		add_theme_color_override("font_color", Color.GOLD)
	else:
		add_theme_color_override("font_color", Color.RED)
		
