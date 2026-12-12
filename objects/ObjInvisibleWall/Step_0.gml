if (global.pause == 0) {
	if (found == 1) {
		if (image_alpha = 1) {
			PlaySound(soundsEnum.INVISIBLEWALL, 200, 0.5 * global.settings.volumeMiscellaneous * global.settings.volumeGeneral, true)
		}
		
		SaveReal("found", 2)
		if (image_alpha > 0) {
			image_alpha -= alphaSpeed
		} else {
			image_alpha = 0
			found = 2
		}
	}

	if (found == 2) {
		instance_destroy()
	}
}