function PreUseItemState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	healTimer++
	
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
	
		if (healTimer > (healTimerValue / 1.5)) {
			var inventoryItem = global.itemsArray[inventory[equipped[0]][1]]
			switch (inventoryItem.type) {
				case (itemTypesEnum.CURE): {
					UseItem(inventoryItem)
					switch (inventoryItem.id) {
						case (0): {
							CreateEffectHeal(
								inventoryItem.timer - (random_range(10, 20)),
								random_range(5, 8),
								random_range(0.9, 1),
								make_color_rgb(
									random_range(205, 255),
									random_range(0, 50),
									random_range(0, 50)
								)
							)
							break	
						}
						case (1): {
							CreateEffectHeal(
								inventoryItem.timer - (random_range(10, 20)),
								random_range(5, 8),
								random_range(0.4, 0.5),
								make_color_rgb(
									random_range(0, 50),
									random_range(205, 255),
									random_range(0, 50)
								)
							)
							break	
						}
						case (2): {
							CreateEffectHeal(
								inventoryItem.timer - (random_range(10, 20)),
								random_range(5, 8),
								random_range(0.6, 0.75), 
								make_color_rgb(
									random_range(205, 255),
									random_range(75, 125),
									random_range(0, 50)
								)
							)
							break	
						}
						case (3): {
							CreateEffectHeal(
								inventoryItem.timer - (random_range(10, 20)),
								random_range(5, 8),
								random_range(0.6, 0.8), 
								make_color_rgb(
									random_range(205, 255),
									random_range(205, 225),
									random_range(25, 75)
								)
							)
							break	
						}
					}
					break	
				}
			}
			state = statesHumanEnum.USEITEM
		}
	} else { state = statesHumanEnum.FREE }
}

function UseItemState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	healTimer++
	
	if (IsOnFloor(self, ObjWall, 1)) {
		if (healTimer > healTimerValue) {
			state = statesHumanEnum.POSTUSEITEM
		}
	} else { state = statesHumanEnum.FREE }
}

function PostUseItemState() {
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