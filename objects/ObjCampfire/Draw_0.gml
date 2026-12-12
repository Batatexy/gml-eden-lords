if (global.pause == 0 and lit != 0) {
	fireTimer++
	if (fireTimer > fireTimerValue) {
		switch (lit) {
			case (1): {
				if (fireIndex >= sprite_get_number(SprCampFireFireStart) - 1) {
					fireIndex = 0
					lit++
				} else { fireIndex++ }
				break
			}
			case (2): {
				if (fireIndex >= sprite_get_number(SprCampFireFire) - 1) {
					fireIndex = 0
				} else { fireIndex++ }
				break
			}
		}
		fireTimer = 0
	}
}

switch (lit) {
	case (1): {
		draw_sprite(SprCampFireFireStart, fireIndex, x - 7, y - 2)
		break
	}
	case (2): {
		draw_sprite(SprCampFireFire, fireIndex, x - 7, y - 2)
		break
	}
}

draw_self()