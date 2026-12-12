if (global.pause == 0) {

	// Acúmulo de velocidade vertical para danos de queda
	if (verticalSpeed > maxVerticalSpeed) { maxVerticalSpeed = verticalSpeed }
	if (state != statesHumanEnum.ROLL and state != statesHumanEnum.POSTROLL) {
		isRoll = false
	}
	
	script_execute(states[state])
	AnimationsHuman()

	StaminaRecovery()
	Position()
	ResetAttackSequence()
	Parry()
	Damage()
	
	if (!isTired and walk) {
		moveSpeedMaxActual = moveSpeedMaxPossible / 2
	} else {
		moveSpeedMaxActual = moveSpeedMaxPossible
	}

}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

function Position() {
	//X = round(x)
	//Y = round(y)

	X = x
	Y = y
	
	if (IsOnFloor(self, ObjWall, 1, true) and !array_contains([
		statesHumanEnum.LEDGE,
		statesHumanEnum.PRECLIMB,
		statesHumanEnum.CLIMB,
		statesHumanEnum.PRESWING,
		statesHumanEnum.SWING,
		statesHumanEnum.HURT,
		statesHumanEnum.DEATH,
		statesHumanEnum.GOD,
		statesHumanEnum.LAND,
	], state)) {
		var lastPosition = array_length(lastSafeX) - 1
		for (var i = 0; i <= lastPosition; i ++) {
			if (i == lastPosition) {
				lastSafeX[lastPosition] = X
				lastSafeY[lastPosition] = Y
			} else {
				lastSafeX[i] = lastSafeX[i + 1]
				lastSafeY[i] = lastSafeY[i + 1]
			}
		}
		SaveReal("lastSafeX", lastSafeX[lastPosition - 3])
		SaveReal("lastSafeY", lastSafeY[lastPosition - 3])
		SaveReal("image_xscale", image_xscale)
	}
}

function ResetAttackSequence() {
	if (state == statesHumanEnum.PREATTACK or state == statesHumanEnum.ATTACK) {
		if (image_index == FindAnimation().frameHit.index and (imageIndexTimer == 0)) {
			CreateWeapon(ObjWeaponAttack)
		}
		attackSequenceTimer = 0
	} else {
		if (attackSequence != 0) {
			if (attackSequenceTimer < attackSequenceTimerValue) {
				attackSequenceTimer++
			} else {
				attackSequenceTimer = 0
				attackSequence = 0
			}
		}
	}
}

function Parry() {
	if (state == statesHumanEnum.PREBLOCK and imageIndexTimer == 1) {
		if (blockWindowLimit > 0) {
			blockWindowLimit = round(blockWindowLimit / 2)
		}
		blockResetTimer = 0
	}
	if (state == statesHumanEnum.PREBLOCK or state == statesHumanEnum.BLOCK or state == statesHumanEnum.POSTBLOCK) {
		if (blockWindowTimer < blockWindowLimit) {
			blockWindowTimer++
		}
	} else {
		blockWindowTimer = 0
	
		if (blockResetTimer >= blockResetTimerValue) {
			blockResetTimer = 0
			blockWindowLimit = blockWindowLimitValue
		}
	}
	if (blockWindowLimit < blockWindowLimitValue and blockResetTimer < blockResetTimerValue) {
		blockResetTimer++
	}
}

function Damage() {
	
	if (object_index == ObjPlayer and hurtType != hurtTypesEnum.WEAPON) {
		switch(state) {
			// Roll
			case (statesHumanEnum.ROLL): {
				EnemyIsAttacking(0)
				break
			}
			// Jump
			default: {
				evasionCountersTriggers[0] = false
				if ((isJump or isWallJump or isDoubleJump) and verticalSpeed < 2) {
					EnemyIsAttacking(2)
				} else {
					evasionCountersTriggers[2] = false
				}
			}
		}
	}

	if (state != statesHumanEnum.GOD and verticalSpeed > 100) { state = statesHumanEnum.DEATH }
	if (state != statesHumanEnum.GOD and life > 0 and hurtTimer == 0) {
		var weaponVar = instance_place(x, y, ObjWeaponAttack)
		if (weaponVar != noone and weaponVar.instance != self and lastWeaponHit != weaponVar) {
			
			if (struct_exists(self, "playerDetected")) {
				playerDetected = true; SaveReal("playerDetected", playerDetected = true);
			}
			
			hurtType = hurtTypesEnum.WEAPON
			lastWeaponHit = weaponVar
			lastInstanceHit = weaponVar.instance

			switch(state) {
				// Defendeu
				case (statesHumanEnum.BLOCK): case (statesHumanEnum.PREBLOCK): case (statesHumanEnum.POSTBLOCK): {
					var t = ((FindAnimation(lastInstanceHit.weapon, lastInstanceHit.attackSequence).evasionType == evasionTypesEnum.DEFLECT) ? (true) : (false))
					// Parry
					if (blockWindowTimer < blockWindowLimit) {
						if (!t) { 
							life -= ((global.weaponsArray[lastInstanceHit.weapon[0]].damage[lastInstanceHit.attackSequence] / 2) * global.weaponsArray[weapon[0]].defense)
							stamina -= ((global.weaponsArray[lastInstanceHit.weapon[0]].damage[lastInstanceHit.attackSequence] / 2) * (1 - global.weaponsArray[weapon[0]].defense))
							PlayHitSound()
						} else {
							if (object_index == ObjPlayer) {
								IncreaseEvasionCounter(1, lastInstanceHit)
							}
						}
						blockWindowLimit = blockWindowLimitValue
						blockWindowTimer = 0
						blockResetTimer = 0
						PlaySound(soundsEnum.DEFLECT, 50, 0.075 * global.settings.volumeCombat * global.settings.volumeGeneral)
					// Block
					} else {
						if (t) { 
							life -= ((global.weaponsArray[lastInstanceHit.weapon[0]].damage[lastInstanceHit.attackSequence] / 2) * global.weaponsArray[weapon[0]].defense)
							stamina -= ((global.weaponsArray[lastInstanceHit.weapon[0]].damage[lastInstanceHit.attackSequence] / 2) * (1 - global.weaponsArray[weapon[0]].defense))
						} else { 
							life -= ((global.weaponsArray[lastInstanceHit.weapon[0]].damage[lastInstanceHit.attackSequence]) * global.weaponsArray[weapon[0]].defense)
							stamina -= ((global.weaponsArray[lastInstanceHit.weapon[0]].damage[lastInstanceHit.attackSequence]) * (1 - global.weaponsArray[weapon[0]].defense))
						} 
						PlayHitSound()
						PlaySound(soundsEnum.BLOCK, 50, 0.175 * global.settings.volumeCombat * global.settings.volumeGeneral)
					}
					state = statesHumanEnum.DEFLECT
					break
				}
				// Rolou
				case (statesHumanEnum.ROLL): {
					var t = ((FindAnimation(lastInstanceHit.weapon, lastInstanceHit.attackSequence).evasionType == evasionTypesEnum.ROLL) ? (true) : (false))
					if (!t) {
						life -= (global.weaponsArray[lastInstanceHit.weapon[0]].damage[lastInstanceHit.attackSequence] / 2)
						PlayHitSound()
					}
					break
				}
				default: {
					// Pulou
					if ((isJump or isWallJump or isDoubleJump) and verticalSpeed < 2) {
						var t = ((FindAnimation(lastInstanceHit.weapon, lastInstanceHit.attackSequence).evasionType == evasionTypesEnum.JUMP) ? (true) : (false))
						if (!t) {
							life -= (global.weaponsArray[lastInstanceHit.weapon[0]].damage[lastInstanceHit.attackSequence] / 2)
						}
					// Tomou o dano completo
					} else {
							
						var s = FindAnimation(lastInstanceHit.weapon, lastInstanceHit.attackSequence).strength
						life -= global.weaponsArray[lastInstanceHit.weapon[0]].damage[lastInstanceHit.attackSequence]
						switch (s) {
							case (strengthEnum.HORIZONTALLIGHT): {
								slowSpeedMultiply = 0.25
								break
							}
							case (strengthEnum.HORIZONTALHEAVY): {
								facing = weaponVar.instance.image_xscale
								moveSpeed = 4
								verticalSpeed = -2.5
								state = statesHumanEnum.HURT
								break
							}
							case (strengthEnum.UPBOTTOMLIGHT): {
								moveSpeed = 0
								slowSpeedMultiply = 0.25
								break
							}
							case (strengthEnum.UPBOTTOMHEAVY): {
								moveSpeed = 0
								slowSpeedMultiply = 0.1
								verticalSpeed = -3
								state = statesHumanEnum.HURT
								break
							}
							case (strengthEnum.BOTTOMUPHEAVY): {
								verticalSpeed = -3
								state = statesHumanEnum.HURT
								break
							}
						}
						
					}
					
					PlayHitSound()
				}
			}

			SaveReal("life", life); SaveReal("stamina", stamina);
			hurtTimer = 1
		}
	
		var spikeVar = instance_place(x, y, ObjSpike) 
		if (spikeVar != noone) {
			hurtType = hurtTypesEnum.SPIKE
			life -= spikeVar.damage
			
			if (maxVerticalSpeed > global.distanceToFallDamage) {
				life -= FallDamage(maxVerticalSpeed); SaveReal("life", life);
			}
			maxVerticalSpeed = 0	
		
			if (life > 0) {
				verticalSpeed = -spikeVar.jumpSpeed
			}
			
			SaveReal("life", life)
			hurtTimer = 1
		}
	}

	if (hurtTimer > 0) {
		hurtTimer++
		switch (hurtType) {
			case (hurtTypesEnum.WEAPON): {
				var s = FindAnimation(lastInstanceHit.weapon, lastInstanceHit.attackSequence).strength
				break
			}
		}
	}
	
	if (hurtTimer == 0 or hurtTimer > hurtTimerValue) {
		hurtTimer = 0
		hurtType = hurtTypesEnum.NOONE
		slowSpeedMultiply = 1
		
		if (state == statesHumanEnum.HURT) {
			state = statesHumanEnum.FREE
		}
	}

}

if (WhiteSpriteOnDamage()) {
	cWhiteTimer = 0
}

if (cWhiteTimer < 10) {
	cWhiteTimer++
	var otherColors = 50 + (25 * cWhiteTimer)
	var oC = ((otherColors > 255) ? (255) : (otherColors))
	cWhite = make_color_rgb(255, oC, oC)	
} else {
	cWhite = c_white
}