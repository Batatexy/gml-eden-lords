function PreBlockState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }

	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	WaterCollision()

	if (image_index < 1) {
		pressFacing = right - left
		if (pressFacing != 0) { 
			moveFacing = pressFacing
		}
	}
	image_xscale = moveFacing
	
	ApplyDeceleration(moveSpeedGain * 2)

	HorizontalPosition()
	VerticalPosition()
		
	if (IsOnFloor(self, ObjWall, 1)) {
		if (lastFrame and lastInstantFrame) {
			state = statesHumanEnum.BLOCK
		}
	} else { state = statesHumanEnum.FREE }
}

function BlockState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }

	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	WaterCollision()
	
	ApplyDeceleration(moveSpeedGain * 2)

	HorizontalPosition()
	VerticalPosition()
		
	if (IsOnFloor(self, ObjWall, 1)) {
		if (lastFrame and lastInstantFrame) {
			if (block) {
				if (rollPressed) {
					stamina -= staminaRoll; SaveReal("stamina", stamina);
					state = statesHumanEnum.ROLL
				} else if (attackPressed) {
					state = statesHumanEnum.PREATTACK	
				}  else if (jumpPressed) {
					stamina -= staminaJump; SaveReal("stamina", stamina);
					verticalSpeed = jumpSpeed
					jumpTimer = 0
					isJump = true
					PlayFootStepSound([], false, 1)
					state = statesHumanEnum.FREE
				} 
			} else { state = statesHumanEnum.POSTBLOCK }
		}
	} else { state = statesHumanEnum.FREE }
}

function DeflectState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	VerticalCollision(global.gravitySpeed)
	HorizontalCollision(facing)
	WaterCollision()
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	deflectTimer++
		
	if (IsOnFloor(self, ObjWall, 1)) {
		if (deflectTimer > deflectTimerValue) {
			moveSpeed = 0
			deflectTimer = 0
		
			if (block) {
				CreateWeapon(ObjWeaponGuard, [statesHumanEnum.PREBLOCK, statesHumanEnum.BLOCK, statesHumanEnum.POSTBLOCK])
				state = statesHumanEnum.BLOCK	
			} else { state = statesHumanEnum.POSTBLOCK }
		}
	} else { state = statesHumanEnum.FREE }
}

function PostBlockState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	VerticalCollision(global.gravitySpeed)
	HorizontalCollision(facing)
	WaterCollision()
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	if (IsOnFloor(self, ObjWall, 1)) {
		if (firstFrame and lastInstantFrame) {
			moveSpeed = 0
			state = statesHumanEnum.FREE
		}
	} else { state = statesHumanEnum.FREE }
}