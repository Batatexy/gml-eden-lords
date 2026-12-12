function PreClimbState() {
	if (life <= 0) {
		y += 12
		x -= (5 * image_xscale)
		verticalSpeed = 0.01
		state = statesHumanEnum.DEATH
	}
	
	if (maxVerticalSpeed > global.distanceToFallDamage) {
		life -= FallDamage(maxVerticalSpeed); SaveReal("life", life);
		maxVerticalSpeed = 0	
	}
	
	verticalSpeed = 0
	horizontalSpeed = 0
	moveSpeed = 0

	if (lastFrame and lastInstantFrame) {
		x = lastLedgeX + (image_xscale * 2)
		y = lastLedgeY - 12
		state = statesHumanEnum.CLIMB
	}
}

function ClimbState() {
	if (life <= 0 ) {
		switch (image_index) {
			case 0: {
				y += 10
				x -= (7 * image_xscale)
				verticalSpeed = 0.01
				break
			}
			case 1: {
				y = lastLedgeY - 17
				lastState = { state: state, variables: [] }
				break
			}
		}

		state = statesHumanEnum.DEATH
	}
	
	if (maxVerticalSpeed > global.distanceToFallDamage) {
		life -= FallDamage(maxVerticalSpeed); SaveReal("life", life);
		maxVerticalSpeed = 0	
	}
	
	verticalSpeed = 0
	horizontalSpeed = 0
	moveSpeed = 0

	var lastIndexFrame = image_number -1
	if (lastInstantFrame) {
		switch (image_index) {
			case 0: {
				x = lastLedgeX + (image_xscale * 7) + (image_xscale * 2)
				y = lastLedgeY - 13
				break
			}
			case (lastIndexFrame): {
				y = lastLedgeY - 17
				if (right or left) {
					moveSpeed = moveSpeedMaxActual / 3
				}
				lastState = { state: state, variables: [] }
				state = statesHumanEnum.FREE
				break
			}
		}
	}
}