event_inherited()

skills = LoadString("skills", [false, false, false])

lifeValue = LoadReal("lifeValue", 50000);
life = LoadReal("life", lifeValue);
lastLifeValue = life

staminaValue = LoadReal("staminaValue", 150);
stamina = LoadReal("stamina", staminaValue);

weapon = LoadString("weapon", [weaponsEnum.BOSS2COMBO1, noone])

combos = LoadString("combos", [
	[weaponsEnum.BOSS2COMBO1],
	[weaponsEnum.BOSS2COMBO2],
	[weaponsEnum.BOSS2COMBO3],
])

moveSpeedMaxPossible = 0.5
moveSpeedMaxActual = moveSpeedMaxPossible
moveSpeedGainValue = 0.025
moveSpeedGain = moveSpeedGainValue

jumpSpeed = -3.5

sprites = [
	{ index: SprBoss2Idle,	                    frameRate: 10,   reset: true,   way: true  },
	{ index: SprBoss2Walk,                      frameRate: 9,    reset: true,   way: true  },
	{ index: SprBoss2Walk,                      frameRate: 8,    reset: true,   way: true  },
	{ index: SprBoss2Jump,                      frameRate: 0,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 7,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 7,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 7,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 4,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 4,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 3,    reset: false,  way: true  },
	{ index: SprBoss2Death,                     frameRate: 7,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 5,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 0,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 7,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 3,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 6,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 4,    reset: false,  way: false },
	{ index: noone,                             frameRate: 0,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 5,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 0,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 5,    reset: false,  way: false },
	{ index: noone,                             frameRate: 5,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 0,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 3,    reset: false,  way: false },
	
	{ index: noone,                             frameRate: 5,    reset: false,  way: true  },
	{ index: noone,                             frameRate: 3,    reset: false,  way: false },
	{ index: noone, frameRate: 0,    reset: false, },
	{ index: noone, frameRate: 0,    reset: false, },
	{ index: noone, frameRate: 0,    reset: false, },
	{ index: noone, frameRate: 0,    reset: false, },
]

//////////////////////////////////////////////////////////////////

deathsValue = 1
deaths = LoadReal("deaths", deathsValue)
soulsDropped = LoadReal("soulsDropped", 3000)
VerifyDeath()



// IA
attackSequenceTimerValue = 50
AIOption = 0
enableAttacks = [false, false, false]
CreateAIVariables(AIOption)

runFunctionsOnDeath = [EarnSkillLedge]



