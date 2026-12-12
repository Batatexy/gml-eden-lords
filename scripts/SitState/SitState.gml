function SittingState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	var objCampfire = instance_place(x, y, ObjCampfire)
	if (objCampfire != noone) {
		if (((objCampfire.x + 8) - x) < 0) { image_xscale = -1 } 
		else { image_xscale = 1 }
	}
	
	if (lastFrame and lastInstantFrame) {
		global.loading = 21
		state = statesHumanEnum.SIT
	}
}

function SitState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	pressFacing = image_xscale
	facing = pressFacing
	
	if (global.loading == 0 and AnyKey()) {
		state = statesHumanEnum.POSTSIT
	}
}

function GettingUpState() {
	if (life <= 0) { state = statesHumanEnum.DEATH }
	
	HorizontalCollision(facing)
	VerticalCollision(global.gravitySpeed)
	
	ApplyDeceleration(moveSpeedGain * 2)
	
	HorizontalPosition()
	VerticalPosition()
	
	if (firstFrame and lastInstantFrame) {
		state = statesHumanEnum.FREE
	}
}