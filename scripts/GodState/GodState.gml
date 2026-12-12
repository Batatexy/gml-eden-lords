// Estado de parado, andando, pulando
function GodState() {
	HorizontalPosition()
	VerticalPosition()
	
	maxVerticalSpeed = 0
	moveSpeed = horizontalSpeed
	pressFacing = right - left
	
	if (pressFacing != 0) {
		facing = pressFacing 
		image_xscale = pressFacing
	}
	
	var godVerticalSpeed = 1
	var godHorizontalSpeed = 1
	if (up) { verticalSpeed -= godVerticalSpeed
	} else if (down) { verticalSpeed += godVerticalSpeed
	} else { verticalSpeed = 0 }
	
	if (left) { horizontalSpeed -= godHorizontalSpeed
	} else if (right) { horizontalSpeed += godHorizontalSpeed
	} else { horizontalSpeed = 0 }

}