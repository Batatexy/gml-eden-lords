if (global.pause == 0) {
	if (!die) {
		var nearArrow = instance_place(x, y, ObjWeaponArrow)
		var nearHuman = instance_place(x, y, _Human)
		if (place_meeting(x, y, ObjWall)) {
			speed = 0
			image_index += ((willDestroy < 8) ? (1) : (0))
			die = true
		} else if (nearHuman != noone and nearHuman.state != statesHumanEnum.DEATH) {
			image_index++
			speed = 0
			die = true
		} else if (nearArrow != noone and !nearArrow.die) {
			image_index++
			speed = 0
			die = true
		}
	}



	if (!die) {
		var range = 3
		if (direction > (270 - range) and direction < (270 + range)) {
			direction = 270
		} else {
			var angle = (((direction <= 90) or (direction > 270)) ? (1) : (-1))
			direction -= (speed / 10) * angle
		}
	
		image_angle = direction
	} else {
		if (image_index > 0) {
			imageIndexTimer++
		
			if (imageIndexTimer > imageIndexTimerValue) {
				image_index++
				imageIndexTimer = 0
			}
		
			if (image_index >= image_number - 1) {
				instance_destroy()
			}
		}
	}
}