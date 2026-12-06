extends CanvasLayer

signal fade_out_finished()
signal fade_in_finished()

var fading = true
var fading_in = true
var opacity = 1.
var fade_time_sec = 0.5

func fade_in_start():
	fading = true
	fading_in = true
	print(fading)

func fade_out_start():
	fading = true
	fading_in = false

func _process(delta: float):
	if not fading:
		return
	
	var incrememnt = 1. / fade_time_sec * delta
	
	if fading_in and opacity > 0:
		opacity -= incrememnt
		
	if fading_in and opacity <= 0:
		fading = false
		fade_in_finished.emit()
		
	if not fading_in and opacity < 1:
		opacity += incrememnt
		
	if not fading_in and opacity >= 1:
		fading = false
		fade_out_finished.emit()
	
	%TransitionRect.modulate = Color(1,1,1,opacity)
	
