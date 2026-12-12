event_inherited();

if (instance.state = statesHumanEnum.DEFLECT) {
	instance_destroy()
}

if (array_length(attackStateArray) == 0 or !array_contains(attackStateArray, instance.state)) {
	trigger = true
}

if (trigger) {
	delay--
	
	if (delay < 0) {
		instance_destroy()
	}
}

with (instance) {

	var weaponVar = instance_place(x, y, ObjWeaponAttack)
	if (weaponVar != noone and weaponVar.instance != self and lastWeaponHit != weaponVar) {
	
		var lastWeaponHitValue = weaponVar
		var lastInstanceHitValue = weaponVar.instance
	
		var t = ((FindAnimation(lastInstanceHitValue.weapon, lastInstanceHitValue.attackSequence).evasionType == evasionTypesEnum.DEFLECT) ? (true) : (false))
		if (blockWindowTimer < blockWindowLimit) {
			lastWeaponHit = weaponVar
			lastInstanceHit = weaponVar.instance
		
			IncreaseEvasionCounter(1, lastInstanceHit)
		
			blockWindowLimit = blockWindowLimitValue
			blockWindowTimer = 0
			blockResetTimer = 0
			PlaySound(soundsEnum.DEFLECT, 50, 0.075 * global.settings.volumeCombat * global.settings.volumeGeneral)
	
			state = statesHumanEnum.DEFLECT
		}
	
	
	}

}