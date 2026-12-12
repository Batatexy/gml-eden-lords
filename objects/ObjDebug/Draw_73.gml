var text1 = ObjPlayer.evasionCounters
var text2 = ObjPlayer.attackSequence
var text3 = PercentageEvasionCounter(ObjBoss2)

if (showText) {
	//draw_text_color(ObjCamera.x, ObjCamera.y + 18 + 10, text1, c_lime, c_lime, c_lime, c_lime, 1)
	draw_text_color(ObjCamera.x, ObjCamera.y + 18 + 10, text1, c_white, c_white, c_white, c_white, 1)
	//draw_text_color(ObjCamera.x, ObjCamera.y + 18 + 25, text2, c_aqua, c_aqua, c_aqua, c_aqua, 1)
	//draw_text_color(ObjCamera.x, ObjCamera.y + 18 + 40, text3, c_red, c_red, c_red, c_red, 1)
}

if (showHitBoxes) {
	with (_Human) {
		var color = c_orange
		draw_set_alpha(0.5);
		draw_rectangle_colour(bbox_left, bbox_top, bbox_right, bbox_bottom, color, color, color, color, false);
		draw_set_alpha(1);
	}
	
	with (ObjWeaponAttack) {
		var color = c_red
		draw_set_alpha(0.5);
		draw_rectangle_colour(bbox_left, bbox_top, bbox_right, bbox_bottom, color, color, color, color, false);
		draw_set_alpha(1);
	}
	with (ObjWeaponGuard) {
		var color = c_blue
		draw_set_alpha(0.5);
		draw_rectangle_colour(bbox_left, bbox_top, bbox_right, bbox_bottom, color, color, color, color, false);
		draw_set_alpha(1);
	}
	with (ObjCampfire) {
		var color = c_green
		draw_set_alpha(0.5);
		draw_rectangle_colour(bbox_left, bbox_top, bbox_right, bbox_bottom, color, color, color, color, false);
		draw_set_alpha(1);
	}
	with (ObjChest) {
		var color = c_lime
		draw_set_alpha(0.5);
		draw_rectangle_colour(bbox_left, bbox_top, bbox_right, bbox_bottom, color, color, color, color, false);
		draw_set_alpha(1);
	}
	with (ObjInvisibleWall) {
		var color = c_white
		draw_set_alpha(0.5);
		draw_rectangle_colour(bbox_left, bbox_top, bbox_right, bbox_bottom, color, color, color, color, false);
		draw_set_alpha(1);
	}
}

if (showBars) {
	with (Enemy) {
		var size = 1
		var posX = x - 20
		var posY = bbox_top - 15
		
		draw_set_alpha(0.5)
		draw_rectangle_colour(posX, posY,     posX + (lifeValue * size), posY + 5, c_black, c_black, c_black, c_black, false)
		if (life > 0) {
			draw_set_alpha(1)
			draw_rectangle_colour(posX, posY,     posX + (life * size), posY + 5, c_red, c_red, c_red, c_red, false)
		}
		draw_set_alpha(0.5)
		draw_rectangle_colour(posX, posY + 7, posX + (staminaValue * size), posY + 11, c_black, c_black, c_black, c_black, false)
		if (stamina > 0) {
			draw_set_alpha(1)
			draw_rectangle_colour(posX, posY + 7, posX + (stamina * size), posY + 11, c_lime, c_lime, c_lime, c_lime, false)
		}
	}
}