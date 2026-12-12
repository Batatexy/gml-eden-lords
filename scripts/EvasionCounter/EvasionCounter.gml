function IncreaseEvasionCounter(evasionType, enemy) {
		var enemyType = FindEnemyType(enemy)
	
		if (enemyType != noone) {
			switch(evasionType) {
				case (0): {
					if (!evasionCountersTriggers[0]) {
						evasionCounters[enemyType][0]++
						SaveString("evasionCounters", evasionCounters);	
					}
					break
				}
				case (1): {
					if (!evasionCountersTriggers[1]) {
						evasionCounters[enemyType][1]++
						SaveString("evasionCounters", evasionCounters);	
					}
					break
				}
				case (2): {
					if (!evasionCountersTriggers[2]) {
						evasionCounters[enemyType][2]++
						SaveString("evasionCounters", evasionCounters);	
					}
					break
				}
			}
		}
}



function EnemyIsAttacking(enemyAttackType) {
	var nearestEnemy = instance_nearest(x, y, Enemy)
	if (nearestEnemy.image_index < FindAnimation(nearestEnemy.weapon, nearestEnemy.attackSequence).frameHit.index and
	distance_to_object(nearestEnemy) < 50 and 
	array_contains([statesHumanEnum.PREATTACK, statesHumanEnum.ATTACK], nearestEnemy.state)) {
		
		switch(enemyAttackType) {
			case (0): {
				
				if ((FindAnimation(nearestEnemy.weapon, nearestEnemy.attackSequence).evasionType == evasionTypesEnum.ROLL) ? (true) : (false)) {
					IncreaseEvasionCounter(0, nearestEnemy)
					evasionCountersTriggers[0] = true
				}
				break
			}
			case (2): {
				if (FindAnimation(nearestEnemy.weapon, nearestEnemy.attackSequence).evasionType == evasionTypesEnum.JUMP) ? (true) : (false) {
					IncreaseEvasionCounter(2, nearestEnemy)
					evasionCountersTriggers[2] = true
				}
				break
			}
		}
	}
	
	return false
}



function PercentageEvasionCounter(enemy) {

	var enemyType = FindEnemyType(enemy)
	
	var evasionCountersIds = [
		{ id: 0, value: ObjPlayer.evasionCounters[enemyType][0] },
		{ id: 1, value: ObjPlayer.evasionCounters[enemyType][1] },
		{ id: 2, value: ObjPlayer.evasionCounters[enemyType][2] },
	]
	
	var sort = []
	
	for (var i = 0; i < 3; i++) {
	    sort[i] = evasionCountersIds[i];
	}

	for (var i = 0; i < 2; i++) {
	    for (var j = 0; j < 2 - i; j++) {
	        if (sort[j].value > sort[j + 1].value) {
	            var temp = sort[j]
	            sort[j] = sort[j + 1]
	            sort[j + 1] = temp
	        }
	    }
	}
	
	var gap = 10
	if ((sort[0].value + (gap - 1) < sort[1].value) and (sort[0].value + (gap - 1) < sort[2].value)) {
		return [sort[0].id]	
	}
	
	if (sort[1].value + (gap - 1) < sort[2].value) {
		return [sort[0].id, sort[1].id]	
	}

	return noone
}



function FindEnemyType(enemy) {
	var enemyType = noone
	switch(enemy.object_index) {
		case (ObjEnemy1): {
			enemyType = 0
			break
		}
			
		case (ObjBoss2): {
			enemyType = 1
			break
		}
	}
	
	return enemyType
}