extends CanvasLayer

signal check_finished(result: bool)

func _on_success_button_pressed() -> void:
	check_finished.emit(true)

func _on_failure_button_pressed() -> void:
	check_finished.emit(false)
