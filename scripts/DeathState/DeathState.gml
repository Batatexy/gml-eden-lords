function DeathState() {
	if (life != 0) {
		life = 0; SaveReal("life", life)
	}
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	
	HorizontalPosition()
	VerticalPosition()
	
	if (IsInCollisionWater()) {
		verticalSpeed *= 0.8
		ApplyDeceleration(moveSpeedGain)
	}

	if (IsOnFloor(self, ObjWall, 1)) {
		ApplyDeceleration(moveSpeedGain)
	}
}