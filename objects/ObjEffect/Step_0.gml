if (global.pause == 0) {
	image_speed = 1
	if (instance != noone) {
		switch(follow) {
			case (1): {
				x = round(instance.xprevious + offset[0])
				y = round(instance.yprevious - offset[1])
				break
			}
			default: {
				x = round(instance.x + offset[0])
				y = round(instance.y - offset[1])
			}	
		}
	}

	if timer > 0 { timerTrigger = true }
	if (timerTrigger) { timer-- }

	effectTimer++
	if (effectTimer > effectTimerValue) {
		if (!timerTrigger and image_index + 2 == image_number) {
			death = true
		}
		effectTimer = 0
		image_index++
	}

	if (timer < 0 and timerTrigger) {
		death = true
	}

	if (death) {
		image_alpha -= alphaOut
		if (image_alpha <= 0) {
			instance_destroy()
		}
	} else {
		if (image_alpha < maxAlpha) {
			image_alpha += alphaIn
		} else {
			image_alpha = maxAlpha
		}
	}
} else { image_speed = 0 }