event_inherited();

if (global.pause == 0) {
	
	EnemyDamageShakeScreen()
	
	if (!death and state = statesHumanEnum.DEATH) {
		with (ObjPlayer) {
			souls += other.soulsDropped; SaveReal("souls", souls);
		}
		
		for(var i = 0; i < array_length(runFunctionsOnDeath); i++) {
			script_execute(runFunctionsOnDeath[i])
		}

		deaths--; SaveReal("deaths", deaths)
		death = true; SaveReal("death", death);
	}
	
	// IA
	var walkDebug = false
	if (walkDebug) { return	}
	
	switch (AIOption) {
		
		case (1): {
			
			Fighting(enableAttacks[0], enableAttacks[1], enableAttacks[2])
			
			//if (playerDetected) {
				
			//} else {
			//	Patrolling()
			//}
			break
			
		}
		
		default: {
			
			if (!playerDetected) {
				walk = true
				Patrolling()
				ConeVision()
				lastPath = noone
			} else {
				walk = false
				Pursuing()
				
				if (distance_to_object(ObjPlayer) > 300) {
					playerDetected = false; SaveReal("playerDetected", playerDetected);
				}
			}
			
			
			if (state == statesHumanEnum.LEDGE) {
				ledgeTimer--
				
				if (ledgeTimer < (ledgeTimerValue / 2)) {
					jumpPressed = true
				}
		
				if (ledgeTimer < (ledgeTimerValue / 4)) {
					if (image_xscale == 1) {
						left = true
						right = false
					} else {
						right = true
						left = false
					}
				}
		
				if (ledgeTimer < 0) {
					jumpPressed = false
					right = false
					left = false
					lastPath = noone
					ledgeTimer = ledgeTimerValue
				}
			} else {
				ledgeTimer = ledgeTimerValue
			}
			
			
			
			
		}
		
	}
	
	
	if (blockTrigger > 0) {
		blockTriggerTimer++
		
		if (blockTriggerTimer > blockTriggerTimerValue) {
			block = false
			blockTriggerTimer = 0	
			blockTrigger = 0
		}
	}


}