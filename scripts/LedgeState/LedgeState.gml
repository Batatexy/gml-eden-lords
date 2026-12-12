// Agarrar quinas de Paredes e soltar, pular ou escalar
function LedgeState() {
	if (life <= 0) {
		y += 18
		x -= (5 * image_xscale)
		verticalSpeed = 0.01
		state = statesHumanEnum.DEATH
	}

	if (maxVerticalSpeed != 0) {
		if (maxVerticalSpeed > global.distanceToFallDamage) {
			life -= FallDamage(maxVerticalSpeed); SaveReal("life", life);
			PlayFootStepSound([], true, 1)
		} else {
			PlayFootStepSound([], false, 0.5)
		}
		maxVerticalSpeed = 0	
	}
	
	lastLedgeX = x
	lastLedgeY = y
	
	verticalSpeed = 0
	horizontalSpeed = 0
	moveSpeed = 0	

	if (lastFrame and lastInstantFrame) {
		if (stamina > 0 and !isTired) {
			// Subir
			if ((up || (jumpPressed and !((image_xscale == 1 and left) or (image_xscale == -1 and right))) ) and !place_meeting(x, y, ObjNoClimbAllowed)) {
				stamina -= staminaClimb; SaveReal("stamina", stamina);
				state = statesHumanEnum.PRECLIMB
			// Pular / Walljump
			} else if (jumpPressed and ((image_xscale == 1 and left) or (image_xscale == -1 and right))) {
				lastState = {state: state, variables: [true]}
				verticalSpeed = jumpSpeed
				moveSpeed =  moveSpeedMaxActual
				isJump = true
				stamina -= staminaJump; SaveReal("stamina", stamina);
				image_xscale = image_xscale * (-1)
				facing = image_xscale
				x += (10 * image_xscale)
				PlayFootStepSound([], false, 1)
			 	state = statesHumanEnum.FREE
			}
		}

		if (down or rollPressed) {
			y += 15
			x -= (5 * image_xscale)
			verticalSpeed = 0.01
			PlayFootStepSound([], false, 0.5)
			state = statesHumanEnum.FREE
		} 
	}
}