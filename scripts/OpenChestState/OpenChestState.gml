function PreOpenChestState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	WaterCollision()
	
	UpdateFacingDirection()
	ApplyAcceleration()
	
	HorizontalPosition()
	VerticalPosition()
	
	var objChest = instance_place(x, y, ObjChest)
	if (IsOnFloor(self, ObjWall, 1) and objChest != noone) {
		if (stamina > 0 and !isTired) {
			if (block) {
				right = false
				left = false
				moveSpeedMaxActual = moveSpeedMaxPossible
				CreateWeapon(ObjWeaponGuard, [statesHumanEnum.PREBLOCK, statesHumanEnum.BLOCK, statesHumanEnum.POSTBLOCK])
				state = statesHumanEnum.PREBLOCK
			} else if (rollPressed) {
				right = false
				left = false
				moveSpeedMaxActual = moveSpeedMaxPossible
				stamina -= staminaRoll; SaveReal("stamina", stamina);
				state = statesHumanEnum.ROLL
			} else if (attackPressed) {
				right = false
				left = false
				moveSpeedMaxActual = moveSpeedMaxPossible
				state = statesHumanEnum.PREATTACK
			}  else if (jumpPressed) {
				right = false
				left = false
				moveSpeedMaxActual = moveSpeedMaxPossible
				stamina -= staminaJump; SaveReal("stamina", stamina);
				verticalSpeed = jumpSpeed
				jumpTimer = 0
				isJump = true
				PlayFootStepSound([], false, 1)
				state = statesHumanEnum.FREE
			} 
		}
		
		var d = objChest.image_xscale
		var distance = 12
		var offDistance = 5
		var offDistanceMultiply = 4
		
		if (d == 1) {
			if (x < (objChest.bbox_right - distance) - offDistance) {
				right = true
				left = false
			} else if (x > (objChest.bbox_right - distance) + offDistance) {
				right = false
				left = true
			} else {
				ChangeOpenChestState(objChest, d)
			}
			if ((x >= (objChest.bbox_right - distance) - (offDistance * offDistanceMultiply)) and (x <= (objChest.bbox_right - distance) + (offDistance * offDistanceMultiply))) {
				moveSpeedMaxActual = moveSpeedMaxPossible / 2
			} else if ((x >= (objChest.bbox_right - distance) - (offDistance * offDistanceMultiply / 2)) and (x <= (objChest.bbox_right - distance) + (offDistance * offDistanceMultiply / 2))) {
				moveSpeedMaxActual = moveSpeedMaxPossible / 4
			} else {
				moveSpeedMaxActual = moveSpeedMaxPossible
			}
		} else {
			if (x > (objChest.bbox_left + distance) + offDistance) {
				right = false
				left = true
			} else if (x < (objChest.bbox_left + distance) - offDistance) {
				right = true
				left = false
			} else {
				ChangeOpenChestState(objChest, d)
			}
			if ((x <= (objChest.bbox_left + distance) + (offDistance * offDistanceMultiply)) and (x >= (objChest.bbox_left + distance) - (offDistance * offDistanceMultiply))) {
				moveSpeedMaxActual = moveSpeedMaxPossible / 2
			} else if ((x <= (objChest.bbox_left + distance) + (offDistance * offDistanceMultiply / 2)) and (x >= (objChest.bbox_left + distance) - (offDistance * offDistanceMultiply / 2))) {
				moveSpeedMaxActual = moveSpeedMaxPossible / 4
			} else {
				moveSpeedMaxActual = moveSpeedMaxPossible
			}
		}
	} else {
		right = false
		left = false
		state = statesHumanEnum.FREE
	}

}


function OpenChestState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	WaterCollision()
	
	ApplyAcceleration()
	
	HorizontalPosition()
	VerticalPosition()

	var objChest = instance_place(x, y, ObjChest)
	if (IsOnFloor(self, ObjWall, 1) and objChest != noone) {
		if (objChest.image_index == objChest.image_number - 1) {
			state = statesHumanEnum.FREE
		}
	} else {
		state = statesHumanEnum.FREE
	}

}

function ChangeOpenChestState(objChest, d) {
	right = false
	left = false
	if (moveSpeed == 0) {
		facing = -d
		moveFacing = -d
		image_xscale = -d
		objChest.open = true
		PlaySound(soundsEnum.OPENCHEST, 500, 1, true)
		state = statesHumanEnum.OPENCHEST
	}
}