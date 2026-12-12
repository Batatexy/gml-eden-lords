function HurtState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }

	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	WaterCollision()
	
	HorizontalPosition()
	VerticalPosition()
}