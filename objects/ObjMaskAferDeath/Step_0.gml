if (global.pause == 0) {
	HorizontalCollision(image_xscale)
	VerticalCollision(global.gravitySpeed)
	HorizontalPosition()
	VerticalPosition()
	ApplyDeceleration(moveSpeedGain * 2)
}