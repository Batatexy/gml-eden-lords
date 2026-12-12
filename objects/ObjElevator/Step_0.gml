if (elevatorInstance == noone) {
	if (isMoving) {
		var movingSpeed = (moveSpeed * movingDirection)
		ObjPlayer.y += movingSpeed
		y += movingSpeed
		
		
		if (place_meeting(x, y + (movingDirection), ObjElevatorStop)) {
			isMoving = false
		}

		if (place_meeting(x, y + (movingDirection * 32), ObjElevatorStop) or
		place_meeting(x, y + (movingDirection * 16), ObjElevatorStop)) {
			if (moveSpeed > moveSpeedMinPossible) {
				moveSpeed -= moveSpeedGain
			}
		} else {
			if (moveSpeed < moveSpeedMaxPossible) {
				moveSpeed += moveSpeedGain
			}
		}
	} else {
		if (moveSpeed > 0) {
			SaveReal("lastX", x)
			SaveReal("lastY", y)
			SaveReal("movingDirection", movingDirection)
		}
		
		y = round(y)
		moveSpeed = 0
	}
} else {
	image_yscale = -20
	y = elevatorInstance.y + 16
	
	if (!elevatorInstance.isMoving) {
		instance_destroy()
	}
}








