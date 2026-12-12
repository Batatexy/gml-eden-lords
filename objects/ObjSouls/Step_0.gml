if (global.pause == 0) {
	image_speed = 1
	if (death and image_index >= image_number - 1) {
		if (sprite_index = SprSouls) {
			sprite_index = SprSoulsEnd
		} else {
			if (visible) {
				visible = false; SaveReal("visible", false);
			}
		}
	}
} else { image_speed = 0 }