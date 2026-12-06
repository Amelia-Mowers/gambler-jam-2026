extends Node3D

signal move_camera_finished()

var moving = false

func move_camera_start(id: String):
	var camera_locations = get_node("Location/CameraLocations")
	var camera = get_node("Location/Camera3D")
	
	moving = true
	
	for n in camera_locations.get_children():
		if n.id == id:
			camera.position = n.position
			camera.rotation = n.rotation
	
	return

func _process(delta: float) -> void:
	if not moving:
		return
		
	move_camera_finished.emit()
	moving = false
