if (global.pause == 0) {
	if (open and image_index < image_number - 1) {
		chestTimer++
		if (chestTimer > chestTimerValue) {
			image_index++
			chestTimer = 0
		}
	}

	if (image_index == image_number - 2 and chestTimer == chestTimerValue) {
		SaveReal("open", true)
		CreateItem(x + (10 * image_xscale), y - 10, item, image_xscale)
		
		with (objLight) {
			death = true
			SaveReal("death", death)
		}
	}
}