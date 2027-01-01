extends Spatial
# Instanced by the vehicle script into the four brake sockets.
func _ready():
	var socket = get_parent()
	if socket == null:
		return
	var n = String(socket.name)
	var left = n.find("LF") >= 0 or n.find("LR") >= 0
	$BrakeR.visible = not left
	$BrakeL.visible = left
