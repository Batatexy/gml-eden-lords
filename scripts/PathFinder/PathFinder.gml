function CreateAIVariables(option = 0) {
	switch (option) {
		
		case (1): {
			
			break
		}
		
		default: {
			// Visão cone:
			originX = x
			originY = bbox_top + 4
			createObjVisionTimerValue = 18
			createObjVisionTimer = createObjVisionTimerValue
			visionRange = 200
			visionAngle = 100
			visionRayCount = 14
			
			// Perseguir o Player
			directionMove = 1
			
			changeLastPathTimerValue = 30
			changeLastPathTimer = changeLastPathTimerValue

			changeDirectionMoveTimerValue = 100
			changeDirectionMoveTimer = changeDirectionMoveTimerValue

			playerDetectedTimerValue = 100
			playerDetectedTimer = 0
			
			lastPath = noone
			nextPathIndex = 0

			ledgeTimerValue = 100
			ledgeTimer = ledgeTimerValue
		}
	}
}














function CreatePaths() {
	instance_destroy(ObjPath)
	pathIdValue = 1; var pathLayer = "Path"; var pathObject = ObjPath;
	
	var path1   = instance_create_layer(2204, 1936, pathLayer, pathObject)
	var path2   = instance_create_layer(2332, 1936, pathLayer, pathObject)
	var path3   = instance_create_layer(2348, 1920, pathLayer, pathObject)
	var path4   = instance_create_layer(2612, 1920, pathLayer, pathObject)
	var path5   = instance_create_layer(2628, 1936, pathLayer, pathObject)
	var path6   = instance_create_layer(2656, 1936, pathLayer, pathObject)
	var path7   = instance_create_layer(2672, 1904, pathLayer, pathObject)
	var path8   = instance_create_layer(2692, 1904, pathLayer, pathObject)
	var path9   = instance_create_layer(2748, 1888, pathLayer, pathObject)
	var path10   = instance_create_layer(2804, 1888, pathLayer, pathObject)
	
	var path11   = instance_create_layer(2820, 1936, pathLayer, pathObject)
	var path12   = instance_create_layer(3124, 1936, pathLayer, pathObject)
	var path13   = instance_create_layer(3140, 1952, pathLayer, pathObject)
	var path14   = instance_create_layer(3292, 1952, pathLayer, pathObject)
	var path15   = instance_create_layer(3308, 1936, pathLayer, pathObject)
	var path16   = instance_create_layer(3412, 1936, pathLayer, pathObject)

	var path17   = instance_create_layer(3472, 1888, pathLayer, pathObject)
	var path18   = instance_create_layer(3592, 1888, pathLayer, pathObject)
	var path19   = instance_create_layer(3616, 1858, pathLayer, pathObject)
	var path20   = instance_create_layer(3644, 1808, pathLayer, pathObject)
	
	var path21   = instance_create_layer(3440, 2080, pathLayer, pathObject)
	var path22   = instance_create_layer(3492, 2080, pathLayer, pathObject)
	var path23   = instance_create_layer(3424, 2096, pathLayer, pathObject)
	var path24   = instance_create_layer(3252, 2096, pathLayer, pathObject)
	var path25   = instance_create_layer(3508, 2112, pathLayer, pathObject)
	var path26   = instance_create_layer(3560, 2112, pathLayer, pathObject)
	var path27   = instance_create_layer(3572, 2192, pathLayer, pathObject)
	var path28   = instance_create_layer(3652, 2192, pathLayer, pathObject)
	var path29   = instance_create_layer(3668, 2208, pathLayer, pathObject)
	var path30   = instance_create_layer(3748, 2208, pathLayer, pathObject)
	
	var path31   = instance_create_layer(3832, 2832, pathLayer, pathObject)
	var path32   = instance_create_layer(3620, 2832, pathLayer, pathObject)
	var path33   = instance_create_layer(4048, 2832, pathLayer, pathObject)
	
	// AddPaths(Estou aqui, [{ path: Se quero vir aqui, task: Faço isso }])
	AddPaths(path1, [{ path: path2, task: GoRight }])
	AddPaths(path2, [{ path: path1, task: GoLeft }, { path: path3, task: GoRightJump }])
	AddPaths(path3, [{ path: path2, task: GoLeft }, { path: path4, task: GoRight }])
	AddPaths(path4, [{ path: path3, task: GoLeft }, { path: path5, task: GoRight }, { path: path7, task: GoRightJump }])
	
	AddPaths(path5, [{ path: path4, task: GoLeftJump }, { path: path6, task: GoRight }])
	AddPaths(path6, [{ path: path5, task: GoLeft }, { path: path7, task: GoRightJump, skills: [true, false, false] }])

	AddPaths(path7, [{ path: path8, task: GoRight }, { path: path4, task: GoLeftJump }, { path: path6, task: GoLeft }])
	AddPaths(path8, [{ path: path7, task: GoLeft }, { path: path9, task: GoRightJump }])
	
	AddPaths(path9, [{ path: path8, task: GoLeftJump }, { path: path10, task: GoRight }])
	AddPaths(path10, [{ path: path9, task: GoLeft }, { path: path11, task: GoRight }])
	
	AddPaths(path11, [{ path: path12, task: GoRight }, { path: path10, task: GoLeftJump, skills: [true, false, false] }])
	AddPaths(path12, [{ path: path11, task: GoLeft }, { path: path13, task: GoRight }])
	
	AddPaths(path13, [{ path: path12, task: GoLeftJump }, { path: path14, task: GoRight }])
	AddPaths(path14, [{ path: path13, task: GoLeft }, { path: path15, task: GoRightJump }])
	
	AddPaths(path15, [{ path: path14, task: GoLeft }, { path: path16, task: GoRight }])
	AddPaths(path16, [{ path: path15, task: GoLeft }, { path: path21, task: GoRightFall, skills: [true, false, false] }, { path: path17, task: GoRightJump, skills: [true, false, false] }])
	
	AddPaths(path17, [{ path: path16, task: GoLeft }, { path: path18, task: GoRight }])
	AddPaths(path18, [{ path: path17, task: GoLeftJump }, { path: path19, task: GoRightJump }])
	
	AddPaths(path19, [{ path: path18, task: GoLeft }, { path: path20, task: GoRightJump }])
	AddPaths(path20, [{ path: path17, task: GoLeft }])
	
	
	
	// Fazer o double jump
	AddPaths(path21, [{ path: path22, task: GoRight }, { path: path23, task: GoLeft }])
	//
	
	AddPaths(path22, [{ path: path21, task: GoLeft },{ path: path25, task: GoRight }])
	AddPaths(path23, [{ path: path24, task: GoLeft }, { path: path21, task: GoRightJump }])
	AddPaths(path24, [{ path: path23, task: GoRight }])
	AddPaths(path25, [{ path: path22, task: GoLeftJump, skills: [true, false, false] }, { path: path26, task: GoRight }])
	AddPaths(path26, [{ path: path25, task: GoLeft }, { path: path27, task: GoRight }])
	
	//
	AddPaths(path27, [{ path: path28, task: GoRight }])
	AddPaths(path28, [{ path: path27, task: GoLeft }, { path: path29, task: GoRight }])
	AddPaths(path29, [{ path: path28, task: GoLeftJump }, { path: path30, task: GoRight }])
	AddPaths(path30, [{ path: path29, task: GoLeft }, { path: path31, task: GoRight }])
	
	
	AddPaths(path31, [{ path: path32, task: GoLeft }, { path: path33, task: GoRight }])
	AddPaths(path32, [{ path: path31, task: GoRight }])
	AddPaths(path33, [{ path: path31, task: GoLeft }])
}



function ConeVision() {
	originX = x
	originY = bbox_top + 4
	createObjVisionTimer--
	if (createObjVisionTimer < 0) {
		for (var i = 0; i < visionRayCount; i++) {
			var rayProgress = i / (visionRayCount - 1)
			var rayAngle = ((image_xscale == 1) ? (0) : (180)) - (visionAngle / 2) + visionAngle * rayProgress
			var rayEndX = originX + lengthdir_x(visionRange, rayAngle)
			var rayEndY = originY + lengthdir_y(visionRange, rayAngle)
						
			var objVision = instance_create_layer(originX, originY, "Vision", ObjVision)
			objVision.direction = point_direction(originX, originY, rayEndX, rayEndY)
			objVision.instance = self
			objVision.deathTimer = visionRange / 7
			objVision.facing = facing
		}
		createObjVisionTimer = createObjVisionTimerValue
	}
}



function Patrolling() {
	var distanceToStop = 15
	if (IsOnFloor(self, ObjWall, 1)) {
		if (directionMove == 1 and IsInCollision(x + distanceToStop, y + 10, ObjWall) and !IsInCollision(x + distanceToStop, y - 10, ObjWall)) {
			right = true
		} else {
			right = false
			
			if (horizontalSpeed == 0) {
				changeDirectionMoveTimer--
					
				if (changeDirectionMoveTimer < 0) {
					directionMove = -1
				}
			} else { changeDirectionMoveTimer = changeDirectionMoveTimerValue }
		}
		
		if (directionMove == -1 and IsInCollision(x - distanceToStop, y + 10, ObjWall) and !IsInCollision(x - distanceToStop, y - 10, ObjWall)) {
			left = true
		} else {
			left = false
			
			if (horizontalSpeed == 0) {
				changeDirectionMoveTimer--
					
				if (changeDirectionMoveTimer < 0) {
					directionMove = 1
				}
			} else { changeDirectionMoveTimer = changeDirectionMoveTimerValue }
		}
	} else {
		right = false
		left = false
	}
	
	
	
	
	if (place_meeting(x, y, ObjPlayer)) {
		playerDetected = true; SaveReal("playerDetected", playerDetected = true);
	}
}



function Pursuing() {
	
	// Pensar em quando o inimigo fica sem stamina e foge, pra onde ele vai? Fica parado?
			
	if (ObjPlayer.lastSafeY[0] == lastSafeY[0]) {

		Fighting(enableAttacks[0], enableAttacks[1], enableAttacks[2])
		
	} else {
		attackPressed = false
		
		if (lastPath == noone) {
			lastPath = instance_nearest(x, y, ObjPath)
		} else {
			nextPathIndex = FindNextNearestPath()
			if (nextPathIndex == noone) {
				if (struct_exists(lastPath, "x")) {
					if (lastPath.x < x) {
						right = false
						left = true
					} else {
						right = true
						left = false
					}
				}
				if (place_meeting(x, y, lastPath)) {
					lastPath = noone
				}
			} else {
				var p = lastPath.pathsArray[nextPathIndex]
				script_execute(p.task)
			
				if (place_meeting(x, y, p.path)) {
					lastPath = noone
				}
			}
		}
		
	}
	
	if (abs(lastSafeX[0] - lastSafeX[2]) < 12) {
		changeLastPathTimer--
		if (changeLastPathTimer < 0) {
			changeLastPathTimer = changeLastPathTimerValue
			lastPath = noone
		}
	} else {
		changeLastPathTimer = changeLastPathTimerValue
	}
}

function FindNextNearestPath() {
	if (!struct_exists(lastPath, "pathsArray")) { return noone }
	
	if (array_length(lastPath.pathsArray) == 1) { return 0 }
	
	var objNearestPathToPlayer = noone
	with (ObjPlayer) {
		objNearestPathToPlayer = instance_nearest(x, y, ObjPath)
	} if (objNearestPathToPlayer == noone or objNearestPathToPlayer == lastPath) { return noone }
	
	// Achar o próximo Path mais próximo do Path do Player
	var distance = infinity
	var iFinal = noone
	for (var i = 0; i < array_length(lastPath.pathsArray); i++) {
		if (VerifyRequiredSkills(lastPath.pathsArray[i], skills)) {
			var distanceToPlayerPath = DistanceToPlayerPath([], lastPath.pathsArray[i].path, objNearestPathToPlayer, skills)

			if (distanceToPlayerPath != noone and distanceToPlayerPath < distance) {
				distance = distanceToPlayerPath
				iFinal = i
			}
		}
	}
	
	return iFinal
}

function VerifyRequiredSkills(objPath, skills) {
	var requiredSkill = true
	if (struct_exists(objPath, "skills")) {
		for (var k = 0; k < array_length(objPath.skills); k++) {
			if (objPath.skills[k] and !skills[k]) {
				requiredSkill = false
			}
		}
	}
	
	return requiredSkill
}

function DistanceToPlayerPath(visitedPaths, objPath, objPathPlayer, skills) {

	// Evitar loops infinitos ao visitar nós já visitados
	if (array_contains(visitedPaths, objPath)) { return noone } else { array_push(visitedPaths, objPath) }

	// Chegou ao path mais próximo do Player, logo a distancia é 0
	if (objPath == objPathPlayer) { return 0 }
	
	var distance = noone
	for (var j = 0; j < array_length(objPath.pathsArray); j++) {
		with (objPath) {
			
			if (!VerifyRequiredSkills(pathsArray[j].path, skills)) { return noone }
			
			// Repetir a pilha de chamadas até algum path retornar 0
			var visitedPath = DistanceToPlayerPath(visitedPaths, pathsArray[j].path, objPathPlayer, skills)
			if (visitedPath != noone) {
				// Somar as distancias até o path para o inimigo tomar o menor caminho
				distance += DistanceToPath(pathsArray[j].path) + visitedPath
			}
		}
	} return distance
}

function DistanceToPath(objPathValue) {
	return distance_to_point(objPathValue.x, objPathValue.y)
}



















function Fighting(enableBlock = true, enableRoll = true, enableJump = true) {

	jumpPressed = false
	rollPressed = false
	//block = false
	attackPressed = false

	//if (stamina > (staminaValue / 2)) {
		
		if (x - ObjPlayer.x < 0) {
			right = true
			left = false
		} else {
			right = false
			left = true
		}

		if (blockTrigger != 2 and enableBlock and distance_to_object(ObjPlayer) < 45 and array_contains([statesHumanEnum.PREATTACK, statesHumanEnum.ATTACK], ObjPlayer.state)) {
			
			var br1 = random_range(0, 100)
			if (br1 > 25) {
				blockTrigger = 1
				block = true
			} else {
				blockTrigger = 2
			}
		} else {
			if (distance_to_object(ObjPlayer) < 25) {

				// Randomizar o próximo combo
				if (attackSequence == 0 and (state != statesHumanEnum.PREATTACK and state != statesHumanEnum.ATTACK)) {
					var nextWeapon = PercentageEvasionCounter(self)
					teste[0] = nextWeapon
					
					var r1 = random_range(0, 100)
					// Executar o combo que o jogador tem dificuldade?
					if (nextWeapon != noone and r1 < 75) {
						
						var r2 = 0
						// Veio mais de 1 opção que o jogador está com dificuldade?
						if (array_length(nextWeapon) > 1) {
							var r3 = random_range(0, 100)
							if (r3 > 75) {
								r2 = floor(random_range(1, array_length(nextWeapon)))
							}
						}
						
						var r4 = floor((random_range(0, array_length(combos[nextWeapon[r2]]))))
						
						weapon[0] = combos[nextWeapon[r2]][r4]
						teste[1] = r2
						teste[2] = r4
						
						attackCounters[nextWeapon[r2]] ++;
						SaveString("attackCounters", attackCounters)
						
					// Executar um combo aleatório
					} else {
						var r10 = floor(random_range(0, array_length(combos)))
						var r11 = floor(random_range(0, array_length(combos[r10])))
						weapon[0] = combos[r10][r11]
						teste[1] = r10
						teste[2] = r11
						
						attackCounters[r10] ++;
						SaveString("attackCounters", attackCounters)
					}
					
				}
				attackPressed = true
			}
		}

	//} else {
		
	//	if (x - ObjPlayer.x < 0) {
	//		right = false
	//		left = true
	//	} else {
	//		right = true
	//		left = false
	//	}
					
	//	if (distance_to_object(ObjPlayer) < 45) {
	//		rollPressed = (enableRoll) ? (true) : (false)
	//	}
	//}
		
	
	
	
	
	
	
	
	
	
	

}

