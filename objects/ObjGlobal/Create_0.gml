global.pause = 0
global.loading = 1

global.gravitySpeed = 0.2
global.horizontalWallDistance = 4
global.distanceToFallDamage = 6.5

// Configurações
global.settings = {
	slot: LoadSetting("slot", 1),
	shake: LoadSetting("shake", 1),
	volumeGeneral: LoadSetting("volumeGeneral", 1),
	volumeMusic: LoadSetting("volumeMusic", 1),
	volumeAmbient: LoadSetting("volumeAmbient", 1),
	volumeFootSteps: LoadSetting("volumeFootSteps", 1),
	volumeCombat: LoadSetting("volumeCombat", 1),
	volumeMiscellaneous: LoadSetting("volumeMiscellaneous", 1),
}

SaveSettings()

global.objItemId = 1
global.objItems = LoadCreateObjects("Items", [])

pathIdValue = 1

function AddPaths(objPath, paths) {
	objPath.pathId = pathIdValue
	
	for (var i = 0; i < array_length(paths); i++) {
		array_push(objPath.pathsArray, paths[i])
	}
	
	pathIdValue++
}



function GoLeft() {
	down = false
	left = true
	right = false
	jumpPressed = false
}

function GoRight() {
	down = false
	left = false
	right = true
	jumpPressed = false
}

function GoRightJump() {
	down = false
	
	if (stamina > 0) {
		left = false
		right = true
		jumpPressed = true
	} else {
		if (IsOnFloor(self, ObjWall, 1)) {
			left = false
			right = false
			jumpPressed = false	
		}
	}
}

function GoLeftJump() {
	down = false
	
	if (stamina > 0) {
		left = true
		right = false
		jumpPressed = true
	} else {
		if (IsOnFloor(self, ObjWall, 1)) {
			left = false
			right = false
			jumpPressed = false	
		}
	}
}

function GoRightFall() {
	left = false
	right = true
	jumpPressed = false
	down = true
}