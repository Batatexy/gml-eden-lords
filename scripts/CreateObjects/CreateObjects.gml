function CreateWeapon(objWeapon, states = []) {
	// layer_get_name(enemy_layer_id);
	var layerName = typeof(self) == ((ObjPlayer) ? ("Player") : ("Enemies"))
	var objWeaponAttack = noone
	
	objWeaponAttack = instance_create_layer(round(x), round(y), layerName, objWeapon)
	
	objWeaponAttack.instance = self
	objWeaponAttack.attackStateArray = states
	
	objWeaponAttack.x = round(X)
	objWeaponAttack.y = round(Y)
	objWeaponAttack.image_xscale = image_xscale
	
	objWeaponAttack.depth = depth - 1
	
	switch (objWeaponAttack.object_index) {
		case (ObjWeaponAttack): {
			objWeaponAttack.mask_index = FindAnimation().weaponHitbox
			break
		}
		case (ObjWeaponGuard): {
			switch (self.object_index) {
				case (ObjPlayer): {
					objWeaponAttack.mask_index = SprHumanDeflectHitbox
					break
				}
			}
	
			break
		}
	}
	
}

function CreateEffectHeal (timer, effectTimerValue, maxAlpha, color) {
	CreateEffect(
		SprSouls, 
		[x, y], 
		timer, 
		effectTimerValue, 
		-1, 
		self, 
		2, 
		[random_range(-1, 1), 4 + random_range(-2, 2)],
		random_range(0.025, 0.05), 
		random_range(0.015, 0.025), 
		maxAlpha,
		color
	)
}

function CreateEffect (
	sprite = SprSouls, 
	spawn = [x, y], 
	timer = 0, 
	effectTimerValue = 8,
	layerValue = -1,
	
	instance = self, 
	follow = 0, 
	offset = [0, 0],
	
	alphaIn = 1,
	alphaOut = 1,
	maxAlpha = 1,
	color = make_color_rgb(255, 255, 255),
) {
	var layerId = layer;
	var layerName = layer_get_name(layerId);
	var objEffect = instance_create_layer(round(spawn[0] + offset[0]), round(spawn[1] - offset[1]), layerName, ObjEffect)
	objEffect.depth = depth + layerValue
	objEffect.sprite_index = sprite
	objEffect.timer = timer
	objEffect.effectTimerValue = effectTimerValue
	objEffect.follow = follow
	objEffect.instance = instance
	objEffect.color = color
	objEffect.alphaIn = alphaIn
	objEffect.alphaOut = alphaOut
	objEffect.maxAlpha = maxAlpha
	objEffect.offset = offset
}

function CreateAmbientSound(size, sound, dynamicHorizontal = false, dynamicVertical = false) {
	var campfireWidth = bbox_right - bbox_left
	var campfireHeight = bbox_bottom - bbox_top
	
	var middleHorizontal = bbox_left + (campfireWidth / 2)
	var middleVertical = bbox_bottom + (campfireHeight / 2)

	var objAmbientSound = instance_create_layer(
		middleHorizontal - (size * 8),
		middleVertical - (size * 8),
		"AmbientSounds", 
		ObjAmbientSound
	)
	objAmbientSound.image_xscale = size
	objAmbientSound.image_yscale = size	
	
	objAmbientSound.dynamicHorizontal = dynamicHorizontal
	objAmbientSound.dynamicVertical = dynamicVertical
	objAmbientSound.sound = sound
}

function CreateItem(spawnX, spawnY, itemValue, facingValue = noone, objItemIdValue = noone) {
	var objItem = instance_create_layer(spawnX, spawnY, "Items", ObjItem)
	with (objItem) {
		item = itemValue
		sprite_index = global.itemsArray[item].sprite
		if (facingValue != noone) {
			facing	= facingValue
		}
		
		if (objItemIdValue != noone) {
			objItemId = objItemIdValue
		} else {
			objItemId = global.objItemId
			global.objItemId++
			
			array_push(global.objItems, [spawnX, spawnY, itemValue, facingValue, objItemId])
			SaveCreateObjects("Items", global.objItems)
		}
		
	}
	
}