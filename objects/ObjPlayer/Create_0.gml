event_inherited()

lifeValue = LoadReal("lifeValue", 100);
life = LoadReal("life", lifeValue);
lastLifeValue = life

staminaValue = LoadReal("staminaValue", 75);
stamina = LoadReal("stamina", staminaValue);

weapon = LoadString("weapon", [weaponsEnum.PLAYERPUNCH, weaponsEnum.PLAYERSWORD1])

state = statesHumanEnum.SIT

// Sprites
sprites = [
	{ index: SprHumanIdle,	                  frameRate: 120,  reset: true,   way: true  },
	{ index: SprHumanWalk,                    frameRate: 5,    reset: true,   way: true  },
	{ index: SprHumanRun,                     frameRate: 5,    reset: true,   way: true  },
	{ index: SprHumanJump,                    frameRate: 0,    reset: false,  way: true  },
	{ index: SprHumanLedge,                   frameRate: 7,    reset: false,  way: true  },
	{ index: SprHumanClimbPre,                frameRate: 7,    reset: false,  way: true  },
	{ index: SprHumanClimb,                   frameRate: 7,    reset: false,  way: true  },
	{ index: SprHumanRoll,                    frameRate: 4,    reset: false,  way: true  },
	{ index: SprHumanAirSpin,                 frameRate: 4,    reset: false,  way: true  },
	{ index: SprHumanLand,                    frameRate: 3,    reset: false,  way: true  },
	{ index: SprHumanDeath,                   frameRate: 7,    reset: false,  way: true  },
	{ index: SprHumanDeathFall,               frameRate: 5,    reset: false,  way: true  },
	{ index: SprHumanWallSlide,               frameRate: 0,    reset: false,  way: true  },
	{ index: SprHumanGrabItem,                frameRate: 5,    reset: false,  way: true  },
	{ index: SprHumanBlockPre,                frameRate: 3,    reset: false,  way: true  },
	{ index: SprHumanBlock,                   frameRate: 6,    reset: false,  way: true  },
	{ index: SprHumanBlockPre,                frameRate: 4,    reset: false,  way: false },
	{ index: SprHumanBlockDeflect,            frameRate: 0,    reset: false,  way: true  },
	{ index: SprHumanSit,                     frameRate: 5,    reset: false,  way: true  },
	{ index: SprHumanSit,                     frameRate: 0,    reset: false,  way: true  },
	{ index: SprHumanSit,                     frameRate: 5,    reset: false,  way: false },
	{ index: SprHumanUseItem,                 frameRate: 5,    reset: false,  way: true  },
	{ index: SprHumanUseItem,                 frameRate: 0,    reset: false,  way: true  },
	{ index: SprHumanUseItem,                 frameRate: 3,    reset: false,  way: false },
	{ index: SprHumanChangeWeapon,            frameRate: 5,    reset: false,  way: true  },
	{ index: SprHumanChangeWeapon,            frameRate: 3,    reset: false,  way: false },
	{ index: SprHumanIdle,	                  frameRate: 10,  reset: true,   way: true  },
	{ index: SprHumanUseGlasses,              frameRate: 5,    reset: false,  way: true  },
	{ index: SprHumanUseGlasses,              frameRate: 0,    reset: false,  way: true  },
	{ index: SprHumanUseGlasses,              frameRate: 3,    reset: false,  way: false },
]
sprite = sprites[spritesHumanEnum.SIT]

//////////////////////////////////////////////////////////////////

spriteMask = SprStaticMasks
spriteMaskIndex = 0

souls = LoadReal("souls", 0)
lastGrabItem = noone
skills = LoadString("skills", [false, false, false])

// Sistema visual
staminaDelaySpeed = 1
lifeDelaySpeed = 0.75
staminaDelayTimer = 20
lifeDelayTimer = 30
lastLifeDelay = life
lastLifeTimer = 0
lastStaminaDelay = stamina
lastStaminaTimer = 0

deathTimerValue = 100
deathTimer = 0

weaponInBack = true
weaponInBackTimerValue = 60
weaponInBackTimer = weaponInBackTimerValue

healArray = LoadString("healArray", [])
healTimerValue = 30
healTimer = 0

glassesTimerValue = 20
glassesTimer = 0

dev = 0;
deadzone = 0.3;

equipped = LoadString("equipped", [0])

estusValue = 3
inventory = LoadString("inventory", [[estusValue, itemsEnum.ESTUS],])


// Roll, Deflect, Jump
evasionCounters = LoadString("evasionCounters", [[0, 0, 0], [0, 0, 0], ])
evasionCountersTriggers = [false, false, false]