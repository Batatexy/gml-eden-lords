function LandState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	var damage = FallDamage(maxVerticalSpeed)
	if (image_index == 0 and life - (damage / 1.5) <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(image_xscale)
	VerticalCollision(global.gravitySpeed)
	WaterCollision()
	
	HorizontalPosition()
	VerticalPosition()
	
	verticalSpeed = 0
	horizontalSpeed = 0
	moveSpeed = 0
	isInAir = false

	// Se rolar
	if (image_index < 2) {
		if (rollPressed) {
			if (maxVerticalSpeed != 0) {
				life -= damage / 1.5; SaveReal("life", life);
				cWhiteTimer = 0
			}
		
			maxVerticalSpeed = 0
			stamina -= staminaRoll; SaveReal("stamina", stamina);
			state = statesHumanEnum.ROLL	
		}
	} else {
	// Se não rolar
		if (maxVerticalSpeed != 0) {
			life -= damage; SaveReal("life", life);
			cWhiteTimer = 0
		}
		
		maxVerticalSpeed = 0	
	}
			
	if (lastFrame and lastInstantFrame) {
		state = statesHumanEnum.FREE
	}
}