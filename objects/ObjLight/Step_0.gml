if (global.pause == 0) {

	if (!create) {
		if (death) {
			alpha = 0
			//instance_destroy()
		}
	
		switch (type) {
			case (lightTypesEnum.TORCH): {
				color = make_color_rgb(255, 220, 0)
				flickering = 3
				alpha = 0.75
				break
			}
			case (lightTypesEnum.CHEST): {
				color = make_color_rgb(255, 150, 0)
				alpha = 0.25
				deathTimer = 0.005
				break
			}
		}
	
		create = true
	}

	if (death) {
		if (alpha > 0) { 
			alpha -= deathTimer 
		} 
		else { 
			alpha = 0;
			//instance_destroy() 
		}
	}

}