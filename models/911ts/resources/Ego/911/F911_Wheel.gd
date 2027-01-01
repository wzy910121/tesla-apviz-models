extends Spatial
# The vehicle script instances this scene in all four wheel sockets.
# Front and rear rims and tyres differ, as on the real car. The left sockets
# are turned 180 degrees, so the left meshes are pre-mirrored.
func _ready():
	var socket = get_parent()
	if socket == null:
		return
	var n = String(socket.name)
	var rear = n.find("LR") >= 0 or n.find("RR") >= 0
	var left = n.find("LF") >= 0 or n.find("LR") >= 0
	$WheelFrontR.visible = not rear and not left
	$WheelFrontL.visible = not rear and left
	$WheelRearR.visible = rear and not left
	$WheelRearL.visible = rear and left
