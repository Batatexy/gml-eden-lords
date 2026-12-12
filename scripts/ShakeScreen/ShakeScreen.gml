function ShakeScreen(amount = 3, timer = 5) {
	ObjCamera.shakeTimer = 0
	ObjCamera.shakeTimerValue = timer
	ObjCamera.shakeAmount = amount * global.settings.shake
}

function PlayerDamageShakeScreen() {
	if (life < lastLifeValue) {
		switch (state) {
			case (statesHumanEnum.PREBLOCK): 
			case (statesHumanEnum.BLOCK): 
			case (statesHumanEnum.POSTBLOCK): 
			case (statesHumanEnum.DEFLECT): {
				ShakeScreen(2, 3)
				break
			}
			default: { ShakeScreen() }
		}
	}
	lastLifeValue = life
}

function EnemyDamageShakeScreen() {
	if (life < lastLifeValue) {
		ShakeScreen(2, 2)
	}
	lastLifeValue = life
}