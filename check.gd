extends CanvasLayer

signal check_finished(result: bool)

var rolls = 2 

var hand
var kept
var roll_button

func _enter_tree() -> void:
	hand = get_node("CenterContainer/VBoxContainer/VBoxContainer/Hand")
	kept = get_node("CenterContainer/VBoxContainer/VBoxContainer/Kept")
	roll_button = get_node("CenterContainer/VBoxContainer/VBoxContainer/Buttons/RollButton")
	
func _ready() -> void:
	start()

func start():
	rolls = 2
	roll_button.text = "Roll: " + str(rolls)
	#roll_button.show()
	hand.roll(3)
	kept.clear()

func _on_roll_button_pressed() -> void:
	kept.add_kept(hand.get_selected())
	hand.roll(3)
	rolls -= 1
	roll_button.text = "Roll: " + str(rolls)
	if rolls <= 0:
		roll_button.hide()

func _on_pass_button_pressed() -> void:
	kept.add_kept(hand.get_selected())
	
	var total_arr = kept.get_kept()
	
	var total = 0
	
	for i in total_arr:
		total += i
	
	if total >= 11:
		check_finished.emit(true)
	else:
		check_finished.emit(false)
