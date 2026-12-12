function PreUseGlassesState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()

	if (IsOnFloor(self, ObjWall, 1)) {
		if (stamina > 0 and !isTired) {
			if (block) {
				CreateWeapon(ObjWeaponGuard, [statesHumanEnum.PREBLOCK, statesHumanEnum.BLOCK, statesHumanEnum.POSTBLOCK])
				state = statesHumanEnum.PREBLOCK
			} else if (rollPressed) {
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
		}
		
		if (image_index == 0 and lastInstantFrame) {
			PlaySound(soundsEnum.SWAP, 10, 0.35)
		}
		
		if (lastFrame and lastInstantFrame) {
			state = statesHumanEnum.USEGLASSES
		}
	} else { state = statesHumanEnum.FREE }
}

function UseGlassesState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	if (IsOnFloor(self, ObjWall, 1)) {
		if (stamina > 0 and !isTired) {
			if (block) {
				CreateWeapon(ObjWeaponGuard, [statesHumanEnum.PREBLOCK, statesHumanEnum.BLOCK, statesHumanEnum.POSTBLOCK])
				state = statesHumanEnum.PREBLOCK
			} else if (rollPressed) {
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
		}
		
		if (lookRight or lookLeft or lookUp or lookDown) {
			glassesTimer = 0
			
			if (lookRight and !lookLeft) { 
				ObjCamera.horizontalOffset = 147
				image_xscale = 1
			}
			else if (lookLeft and !lookRight) { 
				ObjCamera.horizontalOffset = -147 
				image_xscale = -1
			}
			else { ObjCamera.horizontalOffset = 0 }
		
			if (lookUp and !lookDown) { ObjCamera.verticalOffset = -55 } 
			else if (lookDown and !lookUp) { ObjCamera.verticalOffset = 85 } 
			else { ObjCamera.verticalOffset = 0 }
			
			facing = image_xscale
			moveFacing = image_xscale
		} else {
			glassesTimer++
			
			if (glassesTimer > glassesTimerValue) {
				state = statesHumanEnum.POSTUSEGLASSES
			}
		}
	} else { state = statesHumanEnum.FREE }
}

function PostUseGlassesState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	if (IsOnFloor(self, ObjWall, 1)) {
		if (stamina > 0 and !isTired) {
			if (block) {
				CreateWeapon(ObjWeaponGuard, [statesHumanEnum.PREBLOCK, statesHumanEnum.BLOCK, statesHumanEnum.POSTBLOCK])
				state = statesHumanEnum.PREBLOCK
			} else if (rollPressed) {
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
		}
		
		if (firstFrame and lastInstantFrame) {
			state = statesHumanEnum.FREE
		}
	} else { state = statesHumanEnum.FREE }
}