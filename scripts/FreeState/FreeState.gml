function FreeState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	var wallSliding = ((verticalSpeed > 0 and WallDistanceFacing(4, ObjWall, image_xscale)) ? (2) : (1))
	VerticalCollision(global.gravitySpeed / wallSliding)
	WaterCollision()
	
	UpdateFacingDirection()
	ApplyAcceleration()
	
	HorizontalPosition()
	VerticalPosition()
	
	if (IsOnFloor(self, ObjWall, 10) and maxVerticalSpeed > global.distanceToFallDamage) { 
		state = statesHumanEnum.LAND 
	}
	lastState = lastStateValue
	
	if (lastAttackX != 0 or lastAttackY != 0) {
		PlayFootStepSound([], false, 0.5)
		lastAttackX = 0
		lastAttackY = 0
	}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	if (IsOnFloor(self, ObjWall, 1)) {
		if (isInAir) {
			if (abs(horizontalSpeed) < 0.15) {
				PlayFootStepSound([], true, 0.5)
			}
			isInAir = false
		}
	} else {
		isInAir = true
	}

	if (stamina > 0 and !isTired and maxVerticalSpeed <= global.distanceToFallDamage) {
		// No chão
		if (IsOnFloor(self, ObjWall, 1)) {
			isJump = false
			isWallJump = false
			isDoubleJump = false
			
			if (attackPressed) {
				state = statesHumanEnum.PREATTACK
			}
			
			// Rolar
			if (rollPressed) {
				stamina -= staminaRoll; SaveReal("stamina", stamina);
				state = statesHumanEnum.ROLL
			// Defender
			} else if (block) {
				CreateWeapon(ObjWeaponGuard, [statesHumanEnum.PREBLOCK, statesHumanEnum.BLOCK, statesHumanEnum.POSTBLOCK])
				state = statesHumanEnum.PREBLOCK
			// Pulo
			} else if (!rollPressed and jumpPressed and !isJump) {
				stamina -= staminaJump; SaveReal("stamina", stamina);
				verticalSpeed = jumpSpeed
				jumpTimer = 0
				isJump = true
				PlayFootStepSound([], false, 1)
			}
			
		// No ar
		} else {
			// WallJump
			if (skills[skillsHumanEnum.WALLJUMP] and verticalSpeed != 0 and WallDistance(8, ObjWall) and jumpPressed and !isWallJump) {
				if (right or left) { moveSpeed = moveSpeedMaxActual }
				stamina -= staminaJump; SaveReal("stamina", stamina);
				verticalSpeed = jumpSpeed
				jumpTimer = 0
				isWallJump = true
			// DoubleJump
			} else if (skills[skillsHumanEnum.DOUBLEJUMP] and verticalSpeed != 0 and (!WallDistance(6, ObjWall) or isWallJump) and place_meeting(x, y, ObjDoubleJumpWall) and jumpPressed and !isDoubleJump) {
				stamina -= staminaJump; SaveReal("stamina", stamina);
				verticalSpeed = jumpSpeed
				jumpTimer = 0
				isDoubleJump = true
			}
			
			// Agarrar quinas de Paredes e escalar
			if (skills[skillsHumanEnum.LEDGE]) {
				nearestHorizontalWall = WallDistanceFacing(10, ObjWall, image_xscale)
				if (nearestHorizontalWall != noone) {
					if (!place_meeting(x, y, ObjNoClimbAllowed) and (bbox_bottom - 3 < nearestHorizontalWall.bbox_top + 5 and bbox_bottom     > nearestHorizontalWall.bbox_top - 10)) {
						if (abs(horizontalSpeed) > moveSpeedMaxActual / 3) {
							if (image_xscale == 1) { x = nearestHorizontalWall.bbox_left }
							else if (image_xscale == -1) { x = nearestHorizontalWall.bbox_right }
							y = nearestHorizontalWall.bbox_top + bbox_bottom - bbox_top - 10
							lastLedgeX = x
							lastLedgeY = y
							x = lastLedgeX + (image_xscale * 2)
							y = lastLedgeY - 12
							stamina -= staminaClimb; SaveReal("stamina", stamina);
							state = statesHumanEnum.CLIMB
						}
					} else if ((bbox_top < nearestHorizontalWall.bbox_top + 5 and bbox_top > nearestHorizontalWall.bbox_top - 10)) {
						if (verticalSpeed > -1 and !place_meeting(x, y, ObjWater)) {
							if (image_xscale == 1) { x = nearestHorizontalWall.bbox_left }
							else if (image_xscale == -1) { x = nearestHorizontalWall.bbox_right }
							y = nearestHorizontalWall.bbox_top + bbox_bottom - bbox_top - 10
							stamina -= staminaLedge; SaveReal("stamina", stamina);
							state = statesHumanEnum.LEDGE
						}
					}
				}
			}
		}
	}
}

function AnyKey() {
	return (right or left or up or down or jumpPressed or rollPressed or attackPressed or block or interactPressed or changeWeaponPressed or useItemPressed)
}