function PreAttackState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	WaterCollision()
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	var penultFrame = (image_index == FindAnimation().nextState[0] - 1 and lastInstantFrame)
	var lastFrame = (image_index == FindAnimation().nextState[0])
			
	if (IsOnFloor(self, ObjWall, 1)) {
		if (penultFrame or lastFrame) {
			pressFacing = right - left
			if (pressFacing != 0) { 
				moveFacing = pressFacing
			}
			image_xscale = moveFacing
	
			if (penultFrame) {
				// Acelerar no momento do ataque em certos ataques
				switch (FindAnimation().entitySprite) {
					case (SprHumanPunch1_2): {
						moveSpeed = 10
						break
					}
					case (SprEnemy1Attack3): {
						moveSpeed = 7
						break
					}
					case (SprBoss2Attack1): {
						moveSpeed = 4.5
						break
					}
					case (SprBoss2Attack2): {
						moveSpeed = 0
						break
					}
					case (SprBoss2Attack3): {
						moveSpeed = 2.5
						facing = -facing
						break
					}
					default: {
						if (moveFacing == facing or horizontalSpeed == 0) {
							facing = image_xscale
							moveSpeed = 2
						}
					}
				}
				
			} else {
				lastAttackX = x
				lastAttackY = y
			}
			
			if (lastFrame) {
				stamina -= global.weaponsArray[weapon[0]].stamina[attackSequence]; SaveReal("stamina", stamina);
				if (moveSpeed > 0) {
					PlayFootStepSound([], false, 0.5)
				}
				
				PlayAttackSound()
				state = statesHumanEnum.ATTACK
			}
		} else {
			// Sair do estado ao executar alguma ação
			if (blockPressed) {
				CreateWeapon(ObjWeaponGuard, [statesHumanEnum.PREBLOCK, statesHumanEnum.BLOCK, statesHumanEnum.POSTBLOCK])
				state = statesHumanEnum.PREBLOCK
			} else if (rollPressed) {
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
	} else {
		moveSpeed = 0
		state = statesHumanEnum.FREE
	}
	
}

function AttackState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	WaterCollision()

	// Desacelerar após o ataque
	switch (FindAnimation().entitySprite) {
		case (SprHumanPunch1_2): {
			ApplyDeceleration(moveSpeedGain * 25)
			break
		}
		case (SprBoss2Attack1): {
			ApplyDeceleration(moveSpeedGain * 5)
			break
		}
		case (SprBoss2Attack3): {
			ApplyDeceleration(moveSpeedGain * 4)
			break
		}
		default: {
			ApplyDeceleration(moveSpeedGain * 2)
		}
	}
	
	HorizontalPosition()
	VerticalPosition()

	if (image_index == FindAnimation().nextState[1]) {
		switch (FindAnimation().entitySprite) {
			case (SprBoss2Attack3): {
				facing = -facing
				break
			}
		}
		state = statesHumanEnum.POSTATTACK
	}
	
}

function PostAttackState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	WaterCollision()
	
	switch (FindAnimation().entitySprite) {
		case (SprHumanPunch1_2): {
			ApplyDeceleration(moveSpeedGain * 30)
			break
		}
		default: {
			ApplyDeceleration(moveSpeedGain * 2)	
		}
	}
	
	HorizontalPosition()
	VerticalPosition()
	
	// Tocar som de passo em certos ataques
	switch (FindAnimation().entitySprite) {
		case (SprHumanPunch1_2): {
			PlayFootStepSound([7], false, 1)
			break
		}
	}

	if (IsOnFloor(self, ObjWall, 1)) {

		pressFacing = right - left
		if (pressFacing != 0) { facing = pressFacing }
			
		if (stamina > 0 and !isTired) {
			if (block) {
				sumAttackSequence()
				CreateWeapon(ObjWeaponGuard, [statesHumanEnum.PREBLOCK, statesHumanEnum.BLOCK, statesHumanEnum.POSTBLOCK])
				state = statesHumanEnum.PREBLOCK
			} else if (rollPressed) {
				sumAttackSequence()
				stamina -= staminaRoll; SaveReal("stamina", stamina);
				state = statesHumanEnum.ROLL
			} else if (attackPressed) {
				sumAttackSequence()
				state = statesHumanEnum.PREATTACK
			}  else if (jumpPressed) {
				sumAttackSequence()
				stamina -= staminaJump; SaveReal("stamina", stamina);
				verticalSpeed = jumpSpeed
				jumpTimer = 0
				isJump = true
				PlayFootStepSound([], false, 1)
				state = statesHumanEnum.FREE
			} 
		}	
		
		if (lastFrame and lastInstantFrame) {
			sumAttackSequence()
			state = statesHumanEnum.FREE
		}
	} else {
		sumAttackSequence()
		state = statesHumanEnum.FREE
	}
}



function sumAttackSequence() {
	if (attackSequence + 1 > array_length(global.weaponsArray[weapon[0]].entitySprite) - 1) {
		attackSequence = 0
	} else {
		attackSequence++
	}
}