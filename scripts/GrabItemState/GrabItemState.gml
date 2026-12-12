function GrabItemState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	if (IsOnFloor(self, ObjWall, 1)) {
		if (stamina > 0 and !isTired) {
			if (block) {
				facing = image_xscale
				moveFacing = image_xscale
				CreateWeapon(ObjWeaponGuard, [statesHumanEnum.PREBLOCK, statesHumanEnum.BLOCK, statesHumanEnum.POSTBLOCK])
				state = statesHumanEnum.PREBLOCK
			} else if (rollPressed) {
				facing = image_xscale
				moveFacing = image_xscale
				stamina -= staminaRoll; SaveReal("stamina", stamina);
				state = statesHumanEnum.ROLL
			} else if (attackPressed) {
				facing = image_xscale
				moveFacing = image_xscale
				state = statesHumanEnum.PREATTACK
			}  else if (jumpPressed) {
				facing = image_xscale
				moveFacing = image_xscale
				stamina -= staminaJump; SaveReal("stamina", stamina);
				verticalSpeed = jumpSpeed
				jumpTimer = 0
				isJump = true
				PlayFootStepSound([], false, 1)
				state = statesHumanEnum.FREE
			} 
		}
		
		if (image_index == 3 and lastInstantFrame) {
			PlaySound(soundsEnum.PICKUP, 10, 0.3)
		}
		
		if (lastFrame and lastInstantFrame) {
			facing = image_xscale
			moveFacing = image_xscale

			AddItemToInventory(lastGrabItem.item)
			
			for(var i = 0; i < array_length(global.objItems); i++) {
				if (global.objItems[i][4] == lastGrabItem.objItemId) {
					array_delete(global.objItems, i, 1);	
				}
			}
			SaveCreateObjects("Items", global.objItems)
			instance_destroy(lastGrabItem)
			lastGrabItem = noone; SaveString("inventory", inventory);
			state = statesHumanEnum.FREE
		}
	} else { 
		facing = image_xscale
		moveFacing = image_xscale
		state = statesHumanEnum.FREE 
	}
}