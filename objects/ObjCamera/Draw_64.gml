if (instance_exists(ObjPlayer)) {
	// Barras de vida e stamina
	
		// Cores
		var red       = make_colour_rgb(230, 0, 0)
		var green     = make_colour_rgb(0, 150, 0)
		var yellow = make_colour_rgb(153, 119, 0)
	
	// Fundos
	draw_set_alpha(0.5)
	draw_rectangle_colour(1, 1, ((ObjPlayer.lifeValue > 0) ? (ObjPlayer.lifeValue) : (0)), 5, c_black, c_black, c_black, c_black, false)
	draw_rectangle_colour(1, 7, ((ObjPlayer.staminaValue > 0) ? (ObjPlayer.staminaValue) : (0)), 11, c_black, c_black, c_black, c_black, false)
 
	// Barras atrasadas
	draw_set_alpha(1)
	draw_rectangle_colour(1, 1, ((ObjPlayer.lastLifeDelay > 0) ? (ObjPlayer.lastLifeDelay) : (0)), 5, yellow, yellow, yellow, yellow, false)
	draw_rectangle_colour(1, 1, ((ObjPlayer.life > 0) ? (ObjPlayer.life) : (0)), 5, red, red, red, red, false)

	// Barras
	draw_rectangle_colour(1, 7, ((ObjPlayer.lastStaminaDelay > 0) ? (ObjPlayer.lastStaminaDelay) : (0)), 11, yellow, yellow, yellow, yellow, false)
	draw_rectangle_colour(1, 7, ((ObjPlayer.stamina > 0) ? (ObjPlayer.stamina) : (0)), 11, green, green, green, green, false)

	// Almas
	draw_set_font(Font1)
	draw_set_halign(fa_right)
	draw_set_valign(fa_bottom)

	draw_set_colour(c_white)
	draw_text(global.gameWidth, global.gameHeight + 3, ObjPlayer.souls)

	if (array_length(ObjPlayer.inventory) > 0 and array_length(ObjPlayer.equipped) > 0) {
		draw_set_halign(fa_left)
		draw_set_colour(c_white)
		draw_text(0, global.gameHeight - 8, ObjPlayer.inventory[ObjPlayer.equipped[0]][0])
		draw_text(0, global.gameHeight + 3, global.itemsArray[ObjPlayer.inventory[ObjPlayer.equipped[0]][1]].name)
	}

}