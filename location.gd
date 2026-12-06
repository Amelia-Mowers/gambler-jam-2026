extends Node3D

signal move_camera_finished()

var moving = false
var camera_speed = 3

var origin = null
var target = null
var travel_ratio = 0

func move_camera_start(id: String):
	var camera_locations = get_node("Location/CameraLocations")
	
	moving = true
	travel_ratio = 0
	
	if origin == null:
		origin = get_node("Location/CameraLocations/Start")
	
	for n in camera_locations.get_children():
		if n.id == id:
			target = n
	
	return

func _process(delta: float) -> void:
	if not moving:
		return
	
	var travel_distance = origin.position.distance_to(target.position)
	var increment = camera_speed * delta
	travel_ratio += increment / travel_distance
	
	if travel_ratio >= 1:
		travel_ratio = 1
		origin = target
		target = null
		moving = false
		move_camera_finished.emit()
		return
		
	var camera = get_node("Location/Camera3D")
	
	camera.position = origin.position.lerp(target.position, travel_ratio)
	camera.rotation = origin.rotation.lerp(target.rotation, travel_ratio)
	
	
	
