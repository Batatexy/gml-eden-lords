function RollState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }

	HorizontalCollision(moveFacing)
	VerticalCollision(global.gravitySpeed)
	WaterCollision()
	
	if (image_index < 1) {
		pressFacing = right - left
		if (pressFacing != 0) { 
			moveFacing = pressFacing
		}
	}
	facing = moveFacing
	image_xscale = moveFacing
		
	HorizontalPosition()
	VerticalPosition()

	moveSpeedMaxActual = moveSpeedMaxPossible
	moveSpeed = moveSpeedMaxActual * 1.5
	if (image_index > 2) { state = statesHumanEnum.POSTROLL }
}

function PostRollState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(moveFacing)
	VerticalCollision(global.gravitySpeed)
	WaterCollision()
	
	HorizontalPosition()
	VerticalPosition()
	
	moveSpeed = moveSpeedMaxActual
	if (lastFrame and lastInstantFrame) { state = statesHumanEnum.FREE }
}