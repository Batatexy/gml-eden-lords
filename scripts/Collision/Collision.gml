function VerticalCollision(gravityVar) {
	var isFallingVar = ((verticalSpeed >= 0) ? (1) : (-1))
	
	for (var i = 0; i < array_length(walls); i++) {
		var wallVar = instance_place(x, bbox_bottom + verticalSpeed + isFallingVar, walls[i])
		if (wallVar != noone) {
			if (isFallingVar == 1) {
				y = wallVar.bbox_top
			} else {
				y = wallVar.bbox_bottom + (bbox_bottom - bbox_top)
			}
			verticalSpeed = 0
			
			return
		}
	}
	
	verticalSpeed += gravityVar
}





function HorizontalCollision(xscale) {
	var directionVar = (moveSpeed * xscale)
	
	for (var i = 0; i < array_length(walls); i++) {
		var wallVar = instance_place(x + directionVar + (xscale * 2), bbox_bottom, walls[i])
		if (wallVar != noone) {
			var playerSize = ((bbox_right - bbox_left) / 2)
			if (directionVar > 0) {
				x = wallVar.bbox_left - playerSize - 1
			} else if (directionVar < 0) {
				x = wallVar.bbox_right + playerSize + 1
			}
		
			horizontalSpeed = 0
			moveSpeed = 0
			
			return
		}
	}
	
	var slow = ((struct_exists(self, "slowSpeedMultiply")) ? (slowSpeedMultiply) : (1))
	horizontalSpeed = (moveSpeed * slow) * xscale
}
	




function IsOnFloor(instance, floor, distance, exactObjectIndex = false) {
	if (instance_exists(floor)) {
		var objFloor = instance_place(instance.x, instance.bbox_bottom + distance, floor)
		if (objFloor != noone) {
			
			var validateExactObjectIndex = true
			if (exactObjectIndex) {
				validateExactObjectIndex = (objFloor.object_index == floor)
			}
		
			return (instance.verticalSpeed == 0 and validateExactObjectIndex)
			
		} else {
			return false	
		}
	} else {
		return noone
	}
}




// Distância horizontal de paredes
function WallDistance(distance, object) {
	if instance_exists(object) {
		var right = instance_place(x + (distance), y, object)
		var left = instance_place(x - (distance), y, object)
		if (right) {
			return right
		} else if (left) {
			return left
		}
	} else {
		return noone
	}
}




// Distância horizontal de paredes considerando a direção da entidade
function WallDistanceFacing(distance, object, facing) {
	if instance_exists(object) {
		return instance_place(x + (distance * facing), y, object)
	} else {
		return noone
	}
}




// Colisão genérica
function IsInCollision (xVar, yVar, object) {
	if (instance_exists(object)) {
		return (instance_place(xVar, yVar, object) != noone)
	} else {
		return noone
	}
}





function IsInCollisionWater (d = 12) {
	return (IsInCollision(x, bbox_top + d, ObjWater))
}





function WaterCollision() {
	if (IsInCollisionWater()) {
		if (!isInWater) {
			PlaySound(soundsEnum.JUMPWATER, 10, 0.15)
		}
		
		isInWater = true
		verticalSpeed *= 0.8
		
		if (verticalSpeed < maxVerticalSpeed / 2) {
			state = statesHumanEnum.PRESWING
		}
	} else { isInWater = false }
}