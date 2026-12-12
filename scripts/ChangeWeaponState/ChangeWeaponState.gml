function PreChangeWeaponState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	if (IsOnFloor(self, ObjWall, 1)) {
		if (stamina > 0 and !isTired) {
			if (rollPressed) {
				stamina -= staminaRoll; SaveReal("stamina", stamina);
				state = statesHumanEnum.ROLL
			} else if (jumpPressed) {
				stamina -= staminaJump; SaveReal("stamina", stamina);
				verticalSpeed = jumpSpeed
				jumpTimer = 0
				isJump = true
				PlayFootStepSound([], false, 1)
				state = statesHumanEnum.FREE
			} 
		}
		
		if (image_index == 1 and lastInstantFrame) {
			PlaySound(soundsEnum.SWAP, 10, 0.35)
		}

		if (lastFrame and lastInstantFrame) {
			var weapon0 = weapon[0]
			weapon[0] = weapon[1]
			weapon[1] = weapon0
			SaveString("weapon", weapon)
			state = statesHumanEnum.POSTCHANGEWEAPON
		}
	} else { state = statesHumanEnum.FREE }
}

function PostChangeWeaponState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	if (IsOnFloor(self, ObjWall, 1)) {
		if (stamina > 0 and !isTired) {
			if (rollPressed) {
				stamina -= staminaRoll; SaveReal("stamina", stamina);
				state = statesHumanEnum.ROLL
			} else if (jumpPressed) {
				stamina -= staminaJump; SaveReal("stamina", stamina);
				verticalSpeed = jumpSpeed
				jumpTimer = 0
				isJump = true
				PlayFootStepSound([], false, 1)
				state = statesHumanEnum.FREE
			} 
		}
	
		if (firstFrame and lastInstantFrame) {
			state = statesHumanEnum.FREE
		}
	} else { state = statesHumanEnum.FREE }
}