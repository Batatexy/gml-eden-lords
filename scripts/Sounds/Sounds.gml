function PlaySound(type, priority, volume, ignoreOnScreen = false) {
	if (OnScreen() or ignoreOnScreen) {
		var n = floor(random_range(0, array_length(ObjSounds.sounds[type])))
		audio_play_sound(ObjSounds.sounds[type][n], priority, false, volume, 0)
	}
}

function PlayFootStepSound(imageIndex, impact, volume) {
	var objSound = instance_place(x, y, ObjFootSteps)
	if (objSound != noone) { lastObjFootSteps = objSound }
	if (global.loading == 0 and lastObjFootSteps != noone) {
		// Array vazio = não liga para o frameIndex da animação | Ex: Pulo, caindo no chão
		if (array_length(imageIndex) == 0) {
			PlaySound(((impact) ? (lastObjFootSteps.impactType) : (lastObjFootSteps.type)), 5, volume * global.settings.volumeFootSteps * global.settings.volumeGeneral)
		} else {
			if (array_contains(imageIndex, image_index) and imageIndexTimer == 1) {
				PlaySound(((impact) ? (lastObjFootSteps.impactType) : (lastObjFootSteps.type)), 5, volume * global.settings.volumeFootSteps * global.settings.volumeGeneral)
			}
		}
	}
}

function PlayAttackSound() {
	var a = global.weaponsArray[weapon[0]].soundSwing[attackSequence]
	var n = floor(random_range(0, array_length(a)))
	
	audio_play_sound(a[n], 1000, false, global.settings.volumeCombat * global.settings.volumeGeneral, 0)
}

function PlayHitSound() {
	var a = global.weaponsArray[lastInstanceHit.weapon[0]].soundHit[lastInstanceHit.attackSequence]
	var n = floor(random_range(0, array_length(a)))
	
	audio_play_sound(a[n], 1000, false, global.settings.volumeCombat * global.settings.volumeGeneral, 0)
}

function OnScreen() {
	var distanceX = global.gameWidth
	var distanceY = global.gameHeight
	var leftPosition = ObjPlayer.x      - (distanceX  / 2)
	var topPosition  = ObjPlayer.y - 30 - (distanceY / 2)
	var widthSize  = distanceX
	var heightSize = distanceY
	
	return (
		(x > leftPosition) and 
		(x < (leftPosition + widthSize)) and 
		(y > topPosition) and 
		(y < (topPosition + heightSize))
	)
}