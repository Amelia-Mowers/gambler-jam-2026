extends AudioStreamPlayer

@export var voice_map: Dictionary[String, Resource] = {}
var skipped_symbols = [
	" ",
	",",
	".",
	"!",
	"?"
]

func _on_dialogue_label_spoke(letter: String, letter_index: int, speed: float) -> void:
	if skipped_symbols.has(letter):
		return
	var current_speaker = get_parent().dialogue_line.character
	stream = voice_map.get(current_speaker)
	pitch_scale = randf_range(0.9, 1.1)
	play()
