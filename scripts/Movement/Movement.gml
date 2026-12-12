// Determina qual a direção que o player está apontando dependendo de sua velocidade
// Uteis para: FREE
function UpdateFacingDirection() {
	if (image_xscale == facing ) {
		pressFacing = right - left
	} else {
		pressFacing = 0
		if (horizontalSpeed == 0) {
			facing = image_xscale 
		}
	}
	
	if (pressFacing != 0) {
		moveFacing = pressFacing
		
		if (horizontalSpeed == 0) {
			facing = pressFacing 
		}
	}
	
	if (pressFacing == facing) {
		image_xscale = facing 
	}
}

// Aceleração horizontal do jogador ao se movimentar
function ApplyAcceleration() {
	var maxSpeed = ((isTired) ? (moveSpeedMaxActual / 2) : (moveSpeedMaxActual))
	
	if (image_xscale == 1) {
		if (pressFacing == 1) {
			if (moveSpeed < maxSpeed) {
				moveSpeed += moveSpeedGain
			} else {
				if (moveSpeed > maxSpeed) {
					moveSpeed -= moveSpeedGain
				} else {
					moveSpeed = maxSpeed	
				}
			}
		}

		if (pressFacing == -1) {
			if (moveSpeed > 0) {
				moveSpeed -= moveSpeedGain * 2
			} else {
				moveSpeed = 0
			}
		}

		if (pressFacing == 0) {
			if (moveSpeed > 0) {
				moveSpeed -= moveSpeedGain
			} else {
				moveSpeed = 0
			}
		}
	}

	if (image_xscale == -1) {
		if (pressFacing == -1) {
			if (moveSpeed < maxSpeed) {
				moveSpeed += moveSpeedGain
			} else {
				if (moveSpeed > maxSpeed) {
					moveSpeed -= moveSpeedGain
				} else {
					moveSpeed = maxSpeed	
				}
			}
		}

		if (pressFacing == 1) {
			if (moveSpeed > 0) {
				moveSpeed -= moveSpeedGain * 2
			} else {
				moveSpeed = 0
			}
		}

		if (pressFacing == 0) {
			if (moveSpeed > 0) {
				moveSpeed -= moveSpeedGain
			} else {
				moveSpeed = 0
			}
		}
	}
}


function ApplyDeceleration(moveSpeedVar = 0.1) {
	if (moveSpeed > 0) {
		moveSpeed -= moveSpeedVar
	} else {
		moveSpeed = 0
	}
}