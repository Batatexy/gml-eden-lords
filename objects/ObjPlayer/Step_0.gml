event_inherited()

if (global.pause == 0) {

	ToWalk(dev, deadzone)

	changeItemPressed                = keyboard_check_pressed(ord("2"))
	jumpPressed                      = keyboard_check_pressed(vk_space)
	rollPressed                      = keyboard_check_pressed(vk_shift)
	attackPressed                    = mouse_check_button_pressed(mb_left)
	block                            = mouse_check_button(mb_right)
	blockPressed                     = mouse_check_button_pressed(mb_right)
	
	if (gamepad_is_connected(dev)) {
		changeItemPressed             = gamepad_button_check_pressed(dev, gp_padd) or changeItemPressed
		jumpPressed                   = gamepad_button_check_pressed(dev, gp_face1) or jumpPressed
		rollPressed                   = gamepad_button_check_pressed(dev, gp_face2) or rollPressed
	   attackPressed                 = gamepad_button_check_pressed(dev, gp_shoulderr) or attackPressed
		block                         = gamepad_button_check(dev, gp_shoulderl) or block
	   blockPressed                  = gamepad_button_check_pressed(dev, gp_shoulderl) or blockPressed
	}

	switch(state) {
		case (statesHumanEnum.PREOPENCHEST):
		case (statesHumanEnum.OPENCHEST): { break }
		default: {
			right                      = keyboard_check(ord("D"))
			left                       = keyboard_check(ord("A"))
			up                         = keyboard_check(ord("W"))
			upPressed                  = keyboard_check_pressed(ord("W"))
			down                       = keyboard_check(ord("S"))
			
			interactPressed            = keyboard_check_pressed(ord("E"))
			useItemPressed             = keyboard_check_pressed(ord("R"))
			changeWeaponPressed        = keyboard_check_pressed(ord("1"))
			lookLeft                   = keyboard_check(vk_left)
			lookRight                  = keyboard_check(vk_right)
			lookUp                     = keyboard_check(vk_up)
			lookDown                   = keyboard_check(vk_down)

			if (gamepad_is_connected(dev)) {
				right                   = gamepad_axis_value(dev, gp_axislh) > deadzone or right
				left                    = gamepad_axis_value(dev, gp_axislh) < -deadzone or left
				up	                     = gamepad_axis_value(dev, gp_axislv) < -deadzone or up
				upPressed	            = gamepad_axis_value(dev, gp_axislv) < -deadzone or upPressed
				down                    = gamepad_axis_value(dev, gp_axislv) > deadzone or down
				
				interactPressed         = gamepad_button_check_pressed(dev, gp_face4) or interactPressed
				useItemPressed          = gamepad_button_check_pressed(dev, gp_face3) or useItemPressed
			   changeWeaponPressed     = gamepad_button_check_pressed(dev, gp_padu) or changeWeaponPressed

			   var rightX              = gamepad_axis_value(dev, gp_axisrh);
			   var rightY              = gamepad_axis_value(dev, gp_axisrv);
			   lookLeft                = rightX < -0.5 or lookLeft
			   lookRight               = rightX > 0.5 or lookRight
			   lookUp                  = rightY < -0.5 or lookUp
			   lookDown                = rightY > 0.5 or lookDown
			}
		}
	}

	DeathReset()
	VisualBars()
	ChangeBackground()
	InteractInvisibleWall()
	Heal()
	
	if (changeItemPressed) {
		ChangeItem()
	} else {
		if (state = statesHumanEnum.FREE or state = statesHumanEnum.USEGLASSES) {
			if (IsOnFloor(self, ObjWall, 1)) {
				if (interactPressed) {
					InteractSouls()
					GrabItem()
					InteractCampfire()
					OpenChest()
					TakeElevator()
				} else if (array_length(ObjPlayer.inventory) > 0 and array_length(ObjPlayer.equipped) > 0 and useItemPressed and inventory[equipped[0]][0] > 0 and ((global.itemsArray[inventory[equipped[0]][1]].id != 0) or (global.itemsArray[inventory[equipped[0]][1]].id == 0 and life < lifeValue))) {
					state = statesHumanEnum.PREUSEITEM
				} else if (changeWeaponPressed and weapon[1] != noone) {
					state = statesHumanEnum.PRECHANGEWEAPON
				}
			}
		}
	}

	PlayerDamageShakeScreen()
	
	if (state != statesHumanEnum.PREUSEITEM and state != statesHumanEnum.USEITEM and state != statesHumanEnum.POSTUSEITEM) {
		healTimer = 0
	}
	
	
	
	if (state == statesHumanEnum.FREE and IsOnFloor(self, ObjWall, 1)) {
		if (lookLeft or lookRight or lookUp or lookDown) {
			glassesTimer = 0
			state = statesHumanEnum.PREUSEGLASSES
		}
	}
	
	if (state != statesHumanEnum.USEGLASSES) {
		ObjCamera.horizontalOffset = 0 
		ObjCamera.verticalOffset = 0 	
	}

}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

function AddItemToInventory(item) {
	var added = false
	for (var i = 0; i < array_length(inventory); i++) {
		if (inventory[i][1] == item) {
			inventory[i][0]++
			added = true
		}
	}
	
	if (!added) {
		array_push(inventory, [1, item])
	}
	
	// Função que poderá ser desativada em versões futuras
	// Como não terá interface, não tem como equipar o item
	var isEquipped = false
	for (var i = 0; i < array_length(equipped); i++) {
		if (inventory[equipped[i]][1] == item) {
			isEquipped = true
		}
	}
	
	if (!isEquipped) {
		array_push(equipped, array_length(inventory) - 1)
	}
}

function UseItem(inventoryItem) {
	array_push(healArray, [
		inventoryItem.amount,
		inventoryItem.timer,
	]); SaveString("healArray", healArray);
	inventory[equipped[0]][0]--
	if (inventory[equipped[0]][0] <= 0) {
		array_delete(inventory, equipped[0], 1);	
		array_delete(equipped, 0, 1);	
	}
	SaveString("inventory", inventory)
	SaveString("equipped", equipped)
}

function GrabItem() {
	if (instance_exists(ObjItem)) {
		var d = 5
		lastGrabItem = instance_nearest(x, y, ObjItem)
		if (distance_to_object(lastGrabItem) < 5) {
			if (!lastGrabItem.inAir or lastGrabItem.inWater == 3) {
				if (lastGrabItem.x >= X) { image_xscale = 1 } 
				else { image_xscale = -1 }
				state = statesHumanEnum.GRABITEM
			}
		}
	}
}

function OpenChest() {
	var objChest = instance_place(x, y, ObjChest)
	if (objChest != noone and !objChest.open) {
		state = statesHumanEnum.PREOPENCHEST
	}
}

function Heal() {
	if (array_length(healArray) > 0) {
		for (var i = 0; i < array_length(healArray); i++) {
			if (life + healArray[i][0] >= lifeValue) {
				life = lifeValue
			} else {
				life += healArray[i][0]
			}
			healArray[i][1]--
			if (healArray[i][1] < 1) {
				array_delete(healArray, i, 1);
			}
			
			if (array_length(healArray) > 2) {
				array_delete(healArray, 0, 1);	
			}
			
			SaveReal("life", life)
			SaveString("healArray", healArray)
		}
	}
}

function ChangeBackground() {
	var objBackgroundChange = instance_place(x, y, ObjBackgroundChange)
	if (objBackgroundChange != noone and ObjCamera.alpha == 0) {
		ObjCamera.backgrounds[1] = objBackgroundChange.background
		ObjCamera.alphaValue = objBackgroundChange.alpha
	}	
}

function ChangeItem() {
	if (array_length(ObjPlayer.inventory) > 0 and array_length(ObjPlayer.equipped) > 0) {
		var firstItem = equipped[0]
		for (var i = 0; i < array_length(equipped) - 1; i++) {
			equipped[i] = equipped[i + 1]; 
		}
		equipped[array_length(equipped) - 1] = firstItem
		SaveString("equipped", equipped)
	}
}

function InteractSouls() {
	if (place_meeting(x, y, ObjSouls) and !ObjSouls.death) {
		souls += ObjSouls.souls; SaveReal("souls", souls);
		with (ObjSouls) {
			souls = 0
			death = true
			SaveReal("souls", souls); SaveReal("death", true);
		}
	}	
}

function InteractCampfire() {
	var nearCampfire = instance_place(x, y, ObjCampfire)
	if (nearCampfire != noone) {
		var nearCampfireLeft = abs(nearCampfire.bbox_left - x)
		var nearCampfireRight = abs(nearCampfire.bbox_right - x)
		spawnX = ((nearCampfireLeft < nearCampfireRight) ? (nearCampfire.bbox_left) : (nearCampfire.bbox_right)); SaveReal("spawnX", spawnX);
		spawnY = y; SaveReal("spawnY", spawnY);
		
		with (nearCampfire) {
			if (lit == 0) {
				lit = 1
				SaveReal("lit", 2)
			}
		}
		state = statesHumanEnum.PRESIT
	}	
}

function ToWalk(dev, deadzone) {
	if (!array_contains([
		statesHumanEnum.ROLL, 
		statesHumanEnum.POSTROLL,
		statesHumanEnum.PREOPENCHEST,
		statesHumanEnum.OPENCHEST,
	], state)) {

		walk = keyboard_check(vk_alt)
		
		if (gamepad_is_connected(dev)) {
			var leftX = gamepad_axis_value(dev, gp_axislh);
			var analogMagnitude = abs(leftX);

			if (gamepad_is_connected(dev)) {
				   walk = walk || (analogMagnitude > deadzone && analogMagnitude < 0.7);
			}
		}
		
		
	}
}

function InteractInvisibleWall() {
	var nearInvisibleWall = instance_nearest(x, y, ObjInvisibleWall)
	if (nearInvisibleWall != noone and !nearInvisibleWall.found) {
		switch (nearInvisibleWall.type) {
			case (invisibleWallTypesEnum.INTERACT): {
				if (place_meeting(x, y, nearInvisibleWall) and interactPressed) {
					nearInvisibleWall.found = true
				}
				break
			}
			case (invisibleWallTypesEnum.ROLLORATTACK): {
				if (place_meeting(x, y, nearInvisibleWall) and ((state == statesHumanEnum.ROLL))) {
					nearInvisibleWall.found = true
					break
				}
				var nearObjWeapon = instance_nearest(x, y, Weapon)
				if (nearObjWeapon != noone) {
					with (nearObjWeapon) {
						if (place_meeting(x, y, ObjInvisibleWall)) {
							nearInvisibleWall.found = true
						}
					}
					break
				}
				break
			}
			default: {
				if (place_meeting(x, y, nearInvisibleWall)) {
					nearInvisibleWall.found = true
				}
				break
			}
		}
	}
}

function VisualBars() {
	if (lastLifeDelay > lifeValue) {
		lastLifeDelay = life
	} else {
		if (life >= lastLifeDelay) {
			lastLifeDelay = life
			lastLifeTimer = 0
		} else {
			if (lastLifeTimer > lifeDelayTimer) {
				lastLifeDelay -= lifeDelaySpeed
			} else {
				lastLifeTimer ++
			}
		}
	}
	
	if (lastStaminaDelay > staminaValue) {
		lastStaminaDelay = stamina
	} else {
		if (stamina >= lastStaminaDelay) {
			lastStaminaDelay = stamina
			lastStaminaTimer = 0
		} else {
			if (lastStaminaTimer > staminaDelayTimer) {
				lastStaminaDelay -= staminaDelaySpeed
			} else {
				lastStaminaTimer ++
			}
		}
	}	
}

function DeathReset() {
	if (state == statesHumanEnum.DEATH and !death) {
		if (ObjBlackScreen.alpha == 0 or ObjBlackScreen.alpha == 1) {
			deathTimer++
		}
		
		if (deathTimer > deathTimerValue) {
			deathTimer = 0
			global.loading = 11
		}
	}
}

function TakeElevator() {
	var objElevator = instance_place(x, y + 1, ObjElevator)
	if (objElevator != noone and objElevator.elevatorInstance == noone
	
	and (x < objElevator.bbox_right - 16 and x > objElevator.bbox_left + 16)
	
	and !objElevator.isMoving) {
		
		
		var objElevatorCollisionDistance = (abs(objElevator.bbox_right - objElevator.bbox_left) / 2) + 8
		
		var objElevatorCollision1 = instance_create_layer(objElevator.x + objElevatorCollisionDistance, objElevator.y + 32, "Elevator", ObjElevator)
		objElevatorCollision1.elevatorInstance = objElevator
		
		var objElevatorCollision2 = instance_create_layer(objElevator.x - objElevatorCollisionDistance, objElevator.y + 32, "Elevator", ObjElevator)
		objElevatorCollision2.elevatorInstance = objElevator
		
		objElevator.movingDirection = -objElevator.movingDirection
		objElevator.isMoving = true
		
		if (objElevator.movingDirection == -1) {
			y -= 10
		}
	}
}