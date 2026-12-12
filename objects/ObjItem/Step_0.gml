if (global.pause == 0) {
	
	HorizontalCollision(facing)
	VerticalCollision(gravityValue)
	
	if (!inSpike) {
		ApplyDeceleration(moveSpeedGain * 2)
	}
	
	HorizontalPosition()
	VerticalPosition()
	
	if (ObjPlayer.state == statesHumanEnum.GRABITEM and ObjPlayer.image_index > 3) {

	} else {
		if (gravityValue == 0 and inWater != 3) {
			if (place_meeting(x, y, ObjWall)) {
				x = spawnX
			}
			gravityValue = global.gravitySpeed	
		} else {
			if (inWater == 0) {
				if (IsInCollisionWater(6)) { 
					PlaySound(soundsEnum.JUMPWATER, 10, 0.05)
					inWater = 1
				}
			} else if (inWater == 1) {
				verticalSpeed *= 0.7
				if (verticalSpeed < 0.5) { 
					inWater = 2 
				}
			}
			else if (inWater == 2) {
				if (IsInCollisionWater(0)) { 
					verticalSpeed -= 0.27
				} else {
					inWater = 3
					gravityValue = 0
					verticalSpeed = 0
				}
			}

			if (inWater == 3) {
				spawnX = x
				spawnY = y	
			}
			
			if (IsOnFloor(self, ObjWall, 1)) {
				spawnX = x
				spawnY = y
				
				if (inAir) {
					PlaySound(soundsEnum.DROP, 10, 0.15)
					inAir = false
					inSpike = false
				}
			} else {
				inAir = true
			}
			
			var spikeVar = instance_place(x, y, ObjSpike) 
			if (spikeVar != noone and !inSpike) {
				moveSpeed = moveSpeedValue
				verticalSpeed = -spikeVar.jumpSpeed
				inSpike = true
			}
		}
	}
}