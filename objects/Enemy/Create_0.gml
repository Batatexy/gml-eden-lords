event_inherited();

//////////////////////////////////////////////////////////////////

// [[Combos Roll], [Combos Deflect], [Combos Jump]]
combos = LoadString("combos", [
	[weaponsEnum.ENEMY1SWORD1],
	[weaponsEnum.ENEMY1SWORD1],
	[weaponsEnum.ENEMY1SWORD1],
])

// IA:
playerDetected = LoadReal("playerDetected", false)

blockTrigger = 0
blockTriggerTimerValue = 30
blockTriggerTimer = 0

teste = [0, 0, 0]

function VerifyDeath() {
	if (death or deaths == 0) {
		state = statesHumanEnum.DEATH
		lastSpriteIndex = sprites[spritesHumanEnum.DEATH].index
		sprite = lastSpriteIndex
		sprite_index = lastSpriteIndex
		image_index = image_number - 1
	}
}

walls = [ObjWall, ObjWallEnemies]


runFunctionsOnDeath = []

function DropRandomItem() {
	var r = random_range(1, 101)
	if (r > 75) {
		var objItem = itemsEnum.STONE1
		r = floor(random_range(1, 101))
			
		if (r > 80) { 
			objItem = itemsEnum.STONE2 
			r = floor(random_range(1, 101))
			if (r > 85) { 
				objItem = itemsEnum.STONE3 
			}
		}
			
		CreateItem(x, y - 5, objItem)
	}	
}

function EarnSkillLedge() {
	with (ObjPlayer) {
		skills[skillsHumanEnum.LEDGE] = true; SaveString("skills", skills);
	}
}


attackCounters = LoadString("attackCounters", [0, 0, 0])