// Estado de flutuando até a superficie da agua
function PreSwingState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }

	HorizontalCollision(facing)
	VerticalCollision(0)
	
	UpdateFacingDirection()
	ApplyAcceleration()
	
	HorizontalPosition()
	VerticalPosition()
	
	maxVerticalSpeed = 0;
		
	if (instance_place(x, bbox_top + 12, ObjWater) != noone) {
		if (verticalSpeed > -4) {
			verticalSpeed -= global.gravitySpeed
		}
	} else {
		state = statesHumanEnum.SWING
	}
}

// Estado de nadando
function SwingState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(0)
	
	UpdateFacingDirection()
	ApplyAcceleration()
		
	HorizontalPosition()
	VerticalPosition()
	
	verticalSpeed = 0
	
	if (!isTired) {
		isJump = false
			
		if (jumpPressed) {
			stamina -= staminaJump; SaveReal("stamina", stamina);
			verticalSpeed = jumpSpeed
			isJump = true
			state = statesHumanEnum.FREE
		}
	}
}