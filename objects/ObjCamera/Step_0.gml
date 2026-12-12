// Sistema básico de trava de mira

if (ObjPlayer.state == statesHumanEnum.PREUSEGLASSES or ObjPlayer.state == statesHumanEnum.USEGLASSES or ObjPlayer.state == statesHumanEnum.POSTUSEGLASSES) {
	lock = false		
} else {
	var lockCamera = keyboard_check_pressed(ord("Q"))
	
	if (gamepad_is_connected(ObjPlayer.dev)) {
		lockCamera = gamepad_button_check_pressed(ObjPlayer.dev, gp_stickr) or lockCamera
	}
		
	if (lockCamera) {
		lock = !lock
	} 
}

//Deixar em fullscreen com alt + enter
var alt = keyboard_check(vk_alt) 
var enter = keyboard_check_pressed(vk_enter)
var f11 = keyboard_check_pressed(vk_f11)
var f4 = keyboard_check_pressed(vk_f4)

if ((alt and enter) or (f11) or (f4)) {
	window_set_fullscreen(!window_get_fullscreen())
}

// Seguir o Player
if (instance_exists(ObjPlayer)) {
	if (global.pause == 0) {
		
		switch (ObjPlayer.state) {
			case (statesHumanEnum.GOD): {
				camTrailSpeed = 0.5
				smoothnessY = 1
				break
			}
			case (statesHumanEnum.LEDGE): {
				smoothnessX = 4
				smoothnessY = 20
				break
			}
			case (statesHumanEnum.PRECLIMB): {
				smoothnessX = 3
				smoothnessY = 15
				break
			}
			case (statesHumanEnum.CLIMB): {
				smoothnessX = 2
				smoothnessY = 10
				break
			}
			case (statesHumanEnum.ROLL): {
				smoothnessX = 0.5
				break
			}
			case (statesHumanEnum.USEGLASSES): {
				smoothnessX = 2.5
				smoothnessY = 2.5
				camTrailSpeed = 0.25
				break
			}
			default: {
				smoothnessX = 1
				var vTrigger = (ObjPlayer.verticalSpeed > (global.distanceToFallDamage / 1.5)) ? (true) : (false)
				if (vTrigger) {
					camTrailSpeed = lerp(camTrailSpeed, 1, 0.015)
					smoothnessY =   lerp(smoothnessY, 1, 0.015)
				} else {
					camTrailSpeed = lerp(camTrailSpeed, 0.25, 0.1)
					smoothnessY =   lerp(smoothnessY, 4, 0.1)
				}
				break	
			}
		}
		
		if (ObjPlayer.verticalSpeed > (global.distanceToFallDamage / 1.5)) {
			verticalPositionFall = 80
		} else {
			if (verticalPositionFall > 0) {
				verticalPositionFall -= 2	
			}
		}
			
		if (horizontalOffset == 0) {
			horizontalPosition = lerp(horizontalPosition, hpDistance * ObjPlayer.image_xscale, 0.025)
		} else {
			horizontalPosition = hpDistance * ObjPlayer.image_xscale
		}
		
		var halfWidth = (global.gameWidth / 2)
		var halfHeight = (global.gameHeight / 2)
		var centerX = camera_get_view_x(view_camera[0]) + halfWidth - 1
		var centerY = camera_get_view_y(view_camera[0]) + halfHeight - 1
			
		if (!lock) {
			followX = ObjPlayer.xprevious + ((horizontalOffset == 0) ? (horizontalPosition) : (horizontalOffset)) 
			followY = (ObjPlayer.yprevious + verticalOffset) + verticalPositionFall
		} else {
			if (((ObjPlayer.bbox_right - centerX) > halfWidth) or
				((ObjPlayer.bbox_left - centerX) < -halfWidth) or
				((ObjPlayer.bbox_bottom - centerY) > halfHeight) or 
				((ObjPlayer.bbox_top - centerY) < -halfHeight)) {
				lock = false
			}
		}

		x += (followX - halfWidth - x) * camTrailSpeed / smoothnessX
		y += ((followY - (global.gameHeight / verticalPosition)) - y) * camTrailSpeed / smoothnessY

		if (shakeTimer < shakeTimerValue) {
			x += random_range(-shakeAmount, shakeAmount)
			y += random_range(-shakeAmount, shakeAmount)
			shakeTimer++
		}
		
		camera_set_view_pos(view_camera[0], x, y)
	}
	
	// Região em volta da Camera que não será desativada
	//var distanceX = global.gameWidth  * 1.5
	//var distanceY = global.gameHeight * 2
	//left = ObjPlayer.x      - (distanceX  / 2)
	//top  = ObjPlayer.y - 30 - (distanceY / 2)
	//width  = distanceX
	//height = distanceY
	
	//// Fora desta região, desativa tudo
	//instance_deactivate_region(left, top, width, height, false, true)
	//instance_activate_region(left, top, width, height, true)
	
	//// Mantem ativo alguns objetos (Global, Camera e Player)
	//instance_activate_object(ObjGlobal);
	//instance_activate_object(ObjEnums);
	//instance_activate_object(ObjCamera);
	//instance_activate_object(ObjPlayer);
	//instance_activate_object(ObjMaskAferDeath);
	//instance_activate_object(ObjBlackScreen)
	//instance_activate_object(ObjItems)
	//instance_activate_object(ObjSounds)
	//instance_activate_object(ObjWeapons)
	//if (instance_exists(ObjDebug)) {
	//	instance_activate_object(ObjDebug)
	//}
	
}
