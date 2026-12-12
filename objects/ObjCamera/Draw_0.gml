// Parallax
if (!parallaxDebug) {
	for (var i = 0; i < array_length(backgrounds); i++) {
	
		if ((i == 0) or ((i == 1) and (backgrounds[0] != backgrounds[1]))) {
			if (i == 1) {
				alpha += alphaValue
			
				if (alpha >= 1) {
					alpha = 1
					backgrounds[0] = backgrounds[1]
				}
			}
	
			for (var j = 0; j < array_length(backgroundsArray[backgrounds[i]].layers); j++) {

			    var backgroundLayer = backgroundsArray[backgrounds[i]].layers[j]

				var spriteWidth  = sprite_get_width(((variable_struct_exists(backgroundLayer, "sprite")) ? (backgroundLayer.sprite) : (BgGradient)))
				var spriteHeight = sprite_get_height(((variable_struct_exists(backgroundLayer, "sprite")) ? (backgroundLayer.sprite) : (BgGradient)))

				var backgroundX = ((x + (global.gameWidth  / 2)) * backgroundLayer.speedX) + backgroundLayer.distance[0]
				var backgroundY = ((y + (global.gameHeight / 2)) * (1 - backgroundLayer.speedY)) + backgroundLayer.distance[1]

				var offsetX = backgroundX mod spriteWidth

				if (offsetX < 0) {
					offsetX += spriteWidth
				}

				var startX = x - offsetX
				var amountX = ceil(global.gameWidth / spriteWidth) + 2
						
				for (var k = -1; k < amountX; k++) {
					draw_sprite_ext(
						((variable_struct_exists(backgroundLayer, "sprite")) ? (backgroundLayer.sprite) : (BgGradient)),
						0,
						startX + (k * spriteWidth),
						backgroundY,
						1,
						1,
						0,
						((variable_struct_exists(backgroundLayer, "color")) ? (backgroundLayer.color) : (c_white)),
						((i == 0) ? (1) : (alpha))
					)
				}
			}
		} else {
			alpha = 0
		}
	}
}