function AnimationsHuman() {
	
// Quais SPRITES colocar em determinados ESTADOS
switch (state) {
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// NoCLIP
	case (statesHumanEnum.GOD): {
		sprite = sprites[spritesHumanEnum.JUMP]
		spriteIndex = sprite.index
		image_index = 1
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (statesHumanEnum.FREE):
	case (statesHumanEnum.PREOPENCHEST):
	case (statesHumanEnum.OPENCHEST): {
		// No ESTADO de CLIMB o PLAYER dá um TP para cima, bem colado no chão, 
		// mas com o cáculo de 1 pixel a animação de estar no ar era executada
		var distance = ((lastState.state == statesHumanEnum.CLIMB) ? (5) : (1))
		
		// Animação enquanto está no chão
		if (IsOnFloor(self, ObjWall, distance)) {
			// Lançado para a direção oposta ao que estava apontando
			if (abs(horizontalSpeed) > 0.2 and facing != image_xscale) {
				sprite = sprites[spritesHumanEnum.LAND]
				image_index = 5
				imageIndexTimer = 0
				spriteIndex = sprite.index
			} else {
				var objSound = instance_place(x, y, ObjFootSteps)
				if (objSound != noone) {
					lastObjFootSteps = objSound
				}
				// Parado
				if (abs(horizontalSpeed) < 0.15 or (facing != image_xscale)) {
					sprite = sprites[spritesHumanEnum.IDLE]
					spriteIndex = sprite.index
					
					if (!isWalk) {
						PlayFootStepSound([], 5, 0.5)
						isWalk = true
					}
				} else {
					// Andando
					if ((moveSpeed > 0 and moveSpeed < (moveSpeedMaxPossible) / 1.6) or (isTired)) {
						if (sprite.index != sprites[spritesHumanEnum.RUN].index 
						or sprite.index != SprHumanRunWeaponInHands
						or lastInstantFrame) {
							sprite = sprites[spritesHumanEnum.WALK]
							spriteIndex = sprite.index
							PlayFootStepSound([0, 4], false, 0.25)
						}
					// Correndo
					} else {
						if (sprite.index != sprites[spritesHumanEnum.WALK].index or lastInstantFrame) {
							if (variable_struct_exists(global.weaponsArray[weapon[0]], "weaponSprite")) {
								var s = sprites[spritesHumanEnum.RUN]
								sprite = { index: SprHumanRunWeaponInHands, frameRate: s.frameRate, reset: s.reset, way: s.way }
							} else {
								sprite = sprites[spritesHumanEnum.RUN]
							}
							spriteIndex = sprite.index
							PlayFootStepSound([0, 4], false, 0.75)
						}
						
						isWalk = true
					}
				}
			}
				
		// Animações enquanto está no ar
		} else {
			var nearestWall = WallDistanceFacing(4, ObjWall, image_xscale)
			if (verticalSpeed > -0.75 and nearestWall) {
				sprite = sprites[spritesHumanEnum.WALLSLIDE]
				spriteIndex = sprite.index
			} else {
				InAirAnimation()
			}
		}
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Agarrado em uma borda
	case (statesHumanEnum.LEDGE): {
		if (variable_struct_exists(global.weaponsArray[weapon[0]], "weaponSprite")) {
			var s = sprites[spritesHumanEnum.LEDGE]
			sprite = { index: SprHumanLedgeWeaponInHands, frameRate: s.frameRate, reset: s.reset, way: s.way }
		} else {
			sprite = sprites[spritesHumanEnum.LEDGE]
		}
		spriteIndex = sprite.index
		PlayFootStepSound([0], true, 1)
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Escalando
	case (statesHumanEnum.PRECLIMB): {
		if (variable_struct_exists(global.weaponsArray[weapon[0]], "weaponSprite")) {
			var s = sprites[spritesHumanEnum.PRECLIMB]
			sprite = { index: SprHumanClimbPreWeaponInHands, frameRate: s.frameRate, reset: s.reset, way: s.way }
		} else {
			sprite = sprites[spritesHumanEnum.PRECLIMB]
		}
		spriteIndex = sprite.index
		break
	}
	case (statesHumanEnum.CLIMB): {
		sprite = sprites[spritesHumanEnum.CLIMB]
		spriteIndex = sprite.index
		
		PlayFootStepSound([0], false, 0.25)
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Rolando
	case (statesHumanEnum.ROLL):
	case (statesHumanEnum.POSTROLL): {
		if (IsOnFloor(self, ObjWall, 1)) {
			sprite = sprites[spritesHumanEnum.ROLL]
			spriteIndex = sprite.index
			PlayFootStepSound([0], false, 0.75)
			if (!isRoll and image_index == 3) {
				PlayFootStepSound([], true, 1)
				isRoll = true
			}
			
		} else {
			sprite = sprites[spritesHumanEnum.AIRSPIN]
			spriteIndex = sprite.index
		}
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Caindo de altura muito alta
	case (statesHumanEnum.LAND): {
		sprite = sprites[spritesHumanEnum.LAND]
		spriteIndex = sprite.index
		PlayFootStepSound([0], true, 1)
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Morte
	case (statesHumanEnum.DEATH): {
		var distance = ((lastState.state == statesHumanEnum.CLIMB) ? (5) : (1))
		
		if (IsOnFloor(self, ObjWall, distance)) {
			if (!IsInCollisionWater()) {
				if (maxVerticalSpeed > 10) {
					sprite = sprites[spritesHumanEnum.DEATHFALL]
					spriteIndex = sprite.index
				} else {
					sprite = sprites[spritesHumanEnum.DEATH]
					spriteIndex = sprite.index
					
					if (object_index == ObjPlayer) {
						if (place_meeting(x + (20 * image_xscale), y, ObjWall)) {
							if (image_index > 1 and lastInstantFrame ) {
								if (!instance_exists(ObjMaskAferDeath)) {
									var maskAfterDeath = instance_create_layer(x + (1 * image_xscale), y - 14, "Player", ObjMaskAferDeath)
									maskAfterDeath.moveSpeed = 0
								}
								imageIndexTimer = 0
							}
						} else {
							if (image_index > 3 and lastInstantFrame and !instance_exists(ObjMaskAferDeath)) {
								var maskAfterDeath = instance_create_layer(x + (20 * image_xscale), y - 5, "Player", ObjMaskAferDeath)
								maskAfterDeath.moveSpeed = 1.5
							}
						}
					}
				}
			}
			
			PlayFootStepSound([1], true, 1)
		} else {
			InAirAnimation()
		}
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Afundando e depois boiando
	case (statesHumanEnum.PRESWING): {
		InAirAnimation()
		break
	}
	
	// Nadando
	case (statesHumanEnum.SWING): {
		sprite = sprites[spritesHumanEnum.JUMP]
		spriteIndex = sprite.index
		image_index = 0
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Ataque
	case (statesHumanEnum.PREATTACK):
	case (statesHumanEnum.ATTACK): {
		spriteIndex = FindAnimation().entitySprite
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Defesa
	case (statesHumanEnum.PREBLOCK): {
		sprite = sprites[spritesHumanEnum.PREBLOCK]
		spriteIndex = sprite.index
		break
	}
	
	case (statesHumanEnum.BLOCK): {
		sprite = sprites[spritesHumanEnum.BLOCK]
		spriteIndex = sprite.index
		break
	}
	
	case (statesHumanEnum.DEFLECT): {
		sprite = sprites[spritesHumanEnum.DEFLECT]
		spriteIndex = sprite.index
		break
	}
	
	case (statesHumanEnum.POSTBLOCK): {
		sprite = sprites[spritesHumanEnum.POSTBLOCK]
		spriteIndex = sprite.index
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (statesHumanEnum.HURT): {
		if (!IsOnFloor(self, ObjWall, 1)) {
			InAirAnimation()
		}
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Sentando lá ele oxi da Silva
	case (statesHumanEnum.PRESIT): {
		sprite = sprites[spritesHumanEnum.PRESIT]
		spriteIndex = sprite.index
		PlayFootStepSound([2], false, 0.5)
		break
	}
	
	case (statesHumanEnum.SIT): {
		sprite = sprites[spritesHumanEnum.SIT]
		spriteIndex = sprite.index
		image_index = image_number - 1
		break
	}
	
	case (statesHumanEnum.POSTSIT): {
		sprite = sprites[spritesHumanEnum.POSTSIT]
		spriteIndex = sprite.index
		PlayFootStepSound([0], false, 0.5)
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Usando itens
	case (statesHumanEnum.PREUSEITEM): {
		sprite = sprites[spritesHumanEnum.PREUSEITEM]
		spriteIndex = sprite.index
		break
	}
	
	case (statesHumanEnum.USEITEM): {
		sprite = sprites[spritesHumanEnum.USEITEM]
		spriteIndex = sprite.index
		image_index = image_number - 1
		break
	}
	
	case (statesHumanEnum.POSTUSEITEM): {
		sprite = sprites[spritesHumanEnum.POSTUSEITEM]
		spriteIndex = sprite.index
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Trocar armas
	case (statesHumanEnum.PRECHANGEWEAPON): {
		sprite = sprites[spritesHumanEnum.PRECHANGEWEAPON]
		spriteIndex = sprite.index
		break
	}
	
	case (statesHumanEnum.POSTCHANGEWEAPON): {
		sprite = sprites[spritesHumanEnum.POSTCHANGEWEAPON]
		spriteIndex = sprite.index
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Usando o binóculos
	case (statesHumanEnum.PREUSEGLASSES): {
		sprite = sprites[spritesHumanEnum.PREUSEGLASSES]
		spriteIndex = sprite.index
		break
	}
	
	case (statesHumanEnum.USEGLASSES): {
		sprite = sprites[spritesHumanEnum.USEGLASSES]
		spriteIndex = sprite.index
		image_index = image_number - 1
		break
	}
	
	case (statesHumanEnum.POSTUSEGLASSES): {
		sprite = sprites[spritesHumanEnum.POSTUSEGLASSES]
		spriteIndex = sprite.index
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	// Pegando item do chão
	case (statesHumanEnum.GRABITEM): {
		sprite = sprites[spritesHumanEnum.GRABITEMFLOOR]
		spriteIndex = sprite.index
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
}
	
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

// Momento em que troca o SPRITE, analisa o anterior e verifica se 
// precisa reiniciar o frame da animação ou se continua
if (spriteIndex != lastSpriteIndex) {
	switch (spriteIndex) {
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		// Independentes do SPRITE anterior
		case (sprites[spritesHumanEnum.IDLE].index):
		case (sprites[spritesHumanEnum.LEDGE].index):
		case (sprites[spritesHumanEnum.CLIMB].index):
		case (sprites[spritesHumanEnum.PRECLIMB].index):
		case (sprites[spritesHumanEnum.LAND].index):
		case (sprites[spritesHumanEnum.PREBLOCK].index):
		case (sprites[spritesHumanEnum.BLOCK].index):
		case (sprites[spritesHumanEnum.DEFLECT].index):
		case (sprites[spritesHumanEnum.POSTBLOCK].index):
		case (sprites[spritesHumanEnum.PRESIT].index):
		case (sprites[spritesHumanEnum.SIT].index):
		case (sprites[spritesHumanEnum.POSTSIT].index):
		case (sprites[spritesHumanEnum.PREUSEITEM].index):
		case (sprites[spritesHumanEnum.USEITEM].index):
		case (sprites[spritesHumanEnum.POSTUSEITEM].index):
		case (sprites[spritesHumanEnum.PRECHANGEWEAPON].index):
		case (sprites[spritesHumanEnum.POSTCHANGEWEAPON].index):
		case (sprites[spritesHumanEnum.OPENCHEST].index):
		case (sprites[spritesHumanEnum.PREUSEGLASSES].index):
		case (sprites[spritesHumanEnum.USEGLASSES].index):
		case (sprites[spritesHumanEnum.POSTUSEGLASSES].index):
		case (sprites[spritesHumanEnum.GRABITEMFLOOR].index):
		case (SprHumanLedgeWeaponInHands): 
		case (SprHumanClimbPreWeaponInHands):
		case (SprHumanAttack1_1):
		case (SprHumanAttack2_1):
		case (SprHumanAttack2_2):
		case (SprHumanPunch1_1):
		case (SprHumanPunch1_2):
		case (SprEnemy1Attack1): 
		case (SprEnemy1Attack2): 
		case (SprEnemy1Attack3): 
		case (SprBoss2Attack1): 
		case (SprBoss2Attack2): 
		case (SprBoss2Attack3): 
		case (SprBoss2Attack4): 
		{
			image_index = 0
			imageIndexTimer = 0
			break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		// Dependentes de outros SPRITES
		case (sprites[spritesHumanEnum.WALK].index): {
			if (lastSpriteIndex != sprites[spritesHumanEnum.RUN].index and lastSpriteIndex != SprHumanRunWeaponInHands) {
				image_index = 0
				imageIndexTimer = 0
			}
			break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		case (sprites[spritesHumanEnum.RUN].index):
		case (SprHumanRunWeaponInHands): {
			if (lastSpriteIndex != sprites[spritesHumanEnum.WALK].index) {
				image_index = 0
				imageIndexTimer = 0
			}
			break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		case (sprites[spritesHumanEnum.ROLL].index): {
			if (lastSpriteIndex != sprites[spritesHumanEnum.AIRSPIN].index) {
				image_index = 0
				imageIndexTimer = 0
			}
			break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		case (sprites[spritesHumanEnum.AIRSPIN].index): {
			if (lastSpriteIndex != sprites[spritesHumanEnum.ROLL].index) {
				image_index = 0
				imageIndexTimer = 0
			}
			break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		case (sprites[spritesHumanEnum.DEATH].index): {
			image_index = 0
			imageIndexTimer = 0
			break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		case (sprites[spritesHumanEnum.DEATHFALL].index): {
			image_index = 0
			imageIndexTimer = 0
			break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	}
	
	lastSpriteIndex = spriteIndex
	sprite_index = lastSpriteIndex
}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

lastFrame = (image_index == image_number - 1)
firstFrame = (image_index == 0)
firstInstantFrame = (imageIndexTimer == 0)
			
// Funcionamento do avanço dos quadros de cada sprite selecionado
switch (state) {
	case (statesHumanEnum.PREATTACK):
	case (statesHumanEnum.ATTACK):
	case (statesHumanEnum.POSTATTACK): {
		switch (FindAnimation().type) {
			case (weaponTypesEnum.BOW): {
					
					break
			}
			default: {
				// Funcionamento de troca de frames com armas melees
				var attackImageIndex = FindAnimation().frameRate[image_index]
				if (imageIndexTimer >= attackImageIndex) {
					if (!lastFrame) {
						image_index++
						imageIndexTimer = 0
					}
				} else {
					imageIndexTimer ++ 
				}
				
				lastInstantFrame = (imageIndexTimer >= attackImageIndex)
			}
		}
		break
	}
	default: {
		// Funcionamento de troca de frames comum
		if (sprite.frameRate > 0) {
			// Ao chegar no exato número do framerate, o exato ponto antes de trocar para o proximo frame
			if (imageIndexTimer >= sprite.frameRate) {
				// O proximo frame é o ultimo do sprite?
				if ((sprite.way and lastFrame) or (!sprite.way and firstFrame)) {
					// A animação deve resetar?
					if (sprite.reset) {
						image_index = ((sprite.way) ? (0) : (image_number - 1))
						imageIndexTimer = 0
					}
				} else {
					image_index += ((sprite.way) ? (1) : (-1))
					imageIndexTimer = 0
				}
			} else {
				imageIndexTimer ++ 
			}
		} else {
			imageIndexTimer = 0
		}
		
		lastInstantFrame = (imageIndexTimer >= sprite.frameRate)
		break
	}
}
		
}



function InAirAnimation() {
	sprite = sprites[spritesHumanEnum.JUMP]

	// Meio termo
	if (verticalSpeed >= -0.75 and verticalSpeed <= 0.75) {
		image_index = 1
	// Caindo
	} else if (verticalSpeed > 0.75) {
		image_index = 2
	// Pulando
	} else if (verticalSpeed < 0.75) {
		image_index = 0
	}
	
	spriteIndex = sprite.index
}