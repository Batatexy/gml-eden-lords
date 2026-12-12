// Calular o dano de queda
function FallDamage(verticalSpeed) {
	return ((verticalSpeed - global.distanceToFallDamage) * 16)
}



// Mudar a cor para branco quando tomado dano
function WhiteSpriteOnDamage() {
	if (hurtTimer == 0 and state != statesHumanEnum.HURT) {
		return false
	} else {
		return true
	}
}