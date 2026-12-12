event_inherited()

skills = LoadString("skills", [false, false, false])

lifeValue = LoadReal("lifeValue", 100);
life = LoadReal("life", lifeValue);
lastLifeValue = life

staminaValue = LoadReal("staminaValue", 60);
stamina = LoadReal("stamina", staminaValue);

weapon = LoadString("weapon", [weaponsEnum.ENEMY1SWORD1, noone])
combos = LoadString("combos", [
	[weaponsEnum.ENEMY1SWORD1],
	[weaponsEnum.ENEMY1SWORD1],
	[weaponsEnum.ENEMY1SWORD1],
])

//jumpSpeed = -3

sprites = [
	{ index: SprEnemy1Idle,	     frameRate: 120,  reset: true,  way: true},
	{ index: SprEnemy1Run,       frameRate: 7,    reset: true,  way: true},
	{ index: SprEnemy1Run,       frameRate: 7,    reset: true,  way: true},
	{ index: SprEnemy1Jump,      frameRate: 0,    reset: false, way: true},
	
	{ index: SprEnemy1Stealth,                   frameRate: 7,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,                frameRate: 7,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,                   frameRate: 7,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,                    frameRate: 4,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,                 frameRate: 4,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,                    frameRate: 3,    reset: false,  way: true  },
	
	{ index: SprEnemy1Death,       frameRate: 7,    reset: false, way: true},
	
	{ index: SprEnemy1Stealth,               frameRate: 5,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,               frameRate: 0,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,                frameRate: 5,    reset: false,  way: true  },
	{ index: SprEnemy1Deflect,                frameRate: 3,    reset: false,  way: true  },
	{ index: SprEnemy1Deflect,                   frameRate: 6,    reset: false,  way: true  },
	{ index: SprEnemy1Deflect,                frameRate: 4,    reset: false,  way: false },
	{ index: SprEnemy1Deflect,            frameRate: 0,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,                     frameRate: 5,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,                     frameRate: 0,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,                     frameRate: 5,    reset: false,  way: false },
	{ index: SprEnemy1Stealth,                 frameRate: 5,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,                 frameRate: 0,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,                 frameRate: 3,    reset: false,  way: false },
	{ index: SprEnemy1Stealth,            frameRate: 5,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,            frameRate: 3,    reset: false,  way: false },
	{ index: SprEnemy1Stealth,	                  frameRate: 10,  reset: true,   way: true  },
	{ index: SprEnemy1Stealth,              frameRate: 5,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,              frameRate: 0,    reset: false,  way: true  },
	{ index: SprEnemy1Stealth,              frameRate: 3,    reset: false,  way: false },
]

//////////////////////////////////////////////////////////////////

deathsValue = 10
deaths = LoadReal("deaths", deathsValue)
soulsDropped = LoadReal("soulsDropped", ceil(random_range(10, 20)) * 10)

VerifyDeath()

runFunctionsOnDeath = [DropRandomItem]


AIOption = 0
enableAttacks = [true, false, false]
CreateAIVariables(AIOption)