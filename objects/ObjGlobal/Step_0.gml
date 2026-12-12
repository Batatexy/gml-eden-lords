if (global.loading == 0) {
	
	var escape = keyboard_check_pressed(vk_escape)
	
	if (gamepad_is_connected(ObjPlayer.dev)) {
		escape = gamepad_button_check_pressed(ObjPlayer.dev, gp_start) or escape
	}
	
	if (escape) {
		global.pause = !global.pause
	}
}

switch (global.loading) {
	
	// Loading ao carregar o save
	case (1): {
		BlackScreenIncrease(ObjBlackScreen.fadeSpeed)
		break
	}
	case (2): {
		room_restart()
		global.loading++
		break
	}
	case (3): {
		CreateObject()
		CameraReset()
		global.loading++
		break
	}
	case (4): {
		BlackScreenDecrease(ObjBlackScreen.fadeSpeed)
		break
	}
	case (5): {
		global.loading = 0
		break
	}
	
	// Loading pós morte
	case (11): {
		BlackScreenIncrease(ObjBlackScreen.fadeSpeed / 2)
		break
	}
	case (12): {
		var lostSouls = 0
		if (!ObjSouls.death) {
			lostSouls = ((ObjSouls.souls > 1) ? (ObjSouls.souls / 2) : (0))
		}
			
		with (ObjSouls) {
			SaveReal("x", ObjPlayer.lastSafeX[0])
			SaveReal("y", ObjPlayer.lastSafeY[0])
			SaveReal("souls", ceil(ObjPlayer.souls + lostSouls))
			SaveReal("death", false)
			SaveReal("visible", true)
		}
		
		with (_Human) {
			SaveReal("life", lifeValue)
			SaveReal("stamina", staminaValue)
		}
		
		with (Enemy) {
			playerDetected = false; SaveReal("playerDetected", playerDetected);
			SaveReal("death", false)
		}
			
		with (ObjPlayer) {
			ResetPlayerInventory()
			SaveReal("souls", 0)
			SaveReal("death", false)
			SaveString("healArray", [])
			SaveReal("lastSafeX", spawnX)
			SaveReal("lastSafeY", spawnY)
		}

		global.loading++
		break
	}
	case (13): {
		room_restart()
		global.loading++
		break
	}
	case (14): {
		CreateObject()
		CameraReset()
		global.loading++
		break
	}
	case (15): {
		BlackScreenDecrease(ObjBlackScreen.fadeSpeed)
		break
	}
	case (16): {
		global.loading = 0
		break
	}
	
	// Loading pós sentar na fogueira
	case (21): {
		BlackScreenIncrease(ObjBlackScreen.fadeSpeed)
		break
	}
	case (22): {
		with (_Human) {
			SaveReal("life", lifeValue)
			SaveReal("stamina", staminaValue)
		}
		
		with (Enemy) {
			playerDetected = false; SaveReal("playerDetected", playerDetected);
			SaveReal("death", false)
		}
			
		with (ObjPlayer) {
			ResetPlayerInventory()
		}

		global.loading++
		break
	}
	case (23): {
		room_restart()
		global.loading++
		break
	}
	case (24): {
		CreateObject()
		CameraReset()
		global.loading++
		break
	}
	case (25): {
		BlackScreenDecrease(ObjBlackScreen.fadeSpeed)
		break
	}
	case (26): {
		global.loading = 0
		break
	}
	
	
}

function BlackScreenIncrease(fadeSpeed) {
	with (ObjBlackScreen) {
		if (alpha >= 1) {
			alpha = 1
			global.loading++
		} else { alpha += fadeSpeed }
	}
}

function BlackScreenDecrease(fadeSpeed) {
	with (ObjBlackScreen) {
		if (alpha <= 0) {
			alpha = 0
			global.loading++
		} else { alpha -= fadeSpeed }
	}
}

function CameraReset() {
	with (ObjCamera) {
		x = (ObjPlayer.x - (global.gameWidth / 2))
		y = (ObjPlayer.y - (global.gameHeight / verticalPosition))
		alpha = 1
		backgrounds[0] = backgrounds[1]
		//horizontalPosition = hpDistance * ObjPlayer.image_xscale
	}
}

function ResetPlayerInventory() {
	if (array_length(inventory) > 0 and array_length(equipped) > 0) {
		for (var i = 0; i < array_length(inventory); i++) {
			if (inventory[i][1] == itemsEnum.ESTUS) {
				inventory[i][0] = estusValue; 
			}
		}
	} else {
		equipped = [0]
		inventory = [[estusValue, itemsEnum.ESTUS]]
	}
	
	SaveString("inventory", inventory)
	SaveString("equipped", equipped)
}

function CreateObject() {
	// Criar itens dropados
	var objItemsLength = array_length(global.objItems)
		if (objItemsLength > 0) {
		for(var i = 0; i < array_length(global.objItems); i++) {
			var objCreate = global.objItems[i]
			CreateItem(objCreate[0], objCreate[1], objCreate[2], objCreate[3],  objCreate[4])
			global.objItemId++
		}
		global.objItemId = global.objItems[objItemsLength - 1][4] + 1
	}
	
	CreatePaths()
	
}