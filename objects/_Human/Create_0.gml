lifeValue = 100
life = lifeValue
lastLifeValue = life

staminaValue = 100
stamina = staminaValue

// Subsistema de recuperação de stamina
isTired = LoadReal("isTired", false)
lastStaminaValue = stamina
staminaPauseTimerValue = 30
staminaPauseTimer = LoadReal("staminaPauseTimer", 0)

jumpTimerValue = 20
jumpTimer = 0

// Valores de ganhos e gastos
staminaGain = 0.8
staminaJump = 7
staminaLedge = 4
staminaClimb = 7
staminaRoll = 20

// Movimentação / Posicionamento em tela
x = LoadReal("lastSafeX", x); X = x;
y = LoadReal("lastSafeY", y); Y = y

spawnX = LoadReal("spawnX", x); if (spawnX == x) { SaveReal("spawnX", x) }
spawnY = LoadReal("spawnY", y); if (spawnY == y) { SaveReal("spawnY", y) }

lastSafeX = [x, x, x, x, x, x, x, x, x, x]
lastSafeY = [y, y, y, y, y, y, y, y, y, y]

horizontalSpeed = 0
verticalSpeed = 0
maxVerticalSpeed = 0

moveSpeedMaxPossible = 2
moveSpeedMaxActual = moveSpeedMaxPossible
moveSpeedGainValue = 0.1
moveSpeedGain = moveSpeedGainValue
moveSpeed = 0
slowSpeedMultiply = 1

walls = [ObjWall]

jumpSpeed = -3.5
isJump = false; isWallJump = false; isDoubleJump = false; 
isWalk = false; isInAir = false; isRoll = false;
isInWater = false

lastObjFootSteps = noone

pressFacing = 0
image_xscale = LoadReal("image_xscale", -1)
facing = image_xscale
moveFacing = image_xscale

lastLedgeX  = x; lastLedgeY  = y;
lastAttackX = x; lastAttackY = y;

// Ataque
weapon = [weaponsEnum.PLAYERPUNCH, noone]
attackSequence = 0
attackSequenceTimerValue = 20
attackSequenceTimer = 0

// Parry
blockWindowLimitValue = 12 * 2 // Janela de tempo para o parry ser realizado
blockWindowLimit = blockWindowLimitValue
blockWindowTimer = 0 // Temporizador para realizar o parry
blockResetTimerValue = 50 // Após um tempo resetar o parry
blockResetTimer = 0

deflectTimerValue = 10 // Tempo da animação quando defendendo ou parry
deflectTimer = 0

// Tomar dano
lastWeaponHit = noone
lastInstanceHit = noone
hurtTimerValue = 12
hurtTimer = 0
hurtType = hurtTypesEnum.NOONE


cWhite = c_white
cWhiteTimer = 10



death = LoadReal("death", false)

// Ações
lookLeft = false
lookRight = false
lookUp = false
lookDown = false

left = false
right = false
up = false
down = false
jumpPressed = false
rollPressed = false
dodgePressed = false
attackPressed = false
block = false
blockPressed = false
interactPressed = false
useItemPressed = false
changeWeaponPressed = false
changeItemPressed = false
walk = false

// Estados
states = [
	GodState,
	FreeState,
	RollState,
	PostRollState,
	LedgeState,
	PreClimbState,
	ClimbState,
	PreAttackState,
	AttackState,
	PostAttackState,
	PreBlockState,
	BlockState,
	PostBlockState,
	DeflectState,
	LandState,
	DeathState,
	PreSwingState,
	SwingState,
	HurtState,
	SittingState,
	SitState,
	GettingUpState,
	PreUseItemState,
	UseItemState,
	PostUseItemState,
	PreChangeWeaponState,
	PostChangeWeaponState,
	PreOpenChestState,
	OpenChestState,
	PreUseGlassesState,
	UseGlassesState,
	PostUseGlassesState,
	GrabItemState
]
state = statesHumanEnum.FREE
lastStateValue = { state: state, variables: [] }
lastState = lastStateValue

// Sistema de troca de Sprites
image_speed = 0
sprites = [{ index: SprEnemy1Idle, frameRate: 120, reset: true, way: true}]
sprite = sprites[spritesHumanEnum.IDLE]

spriteIndex = noone
imageIndexTimer = 0
lastSpriteIndex = noone
firstFrame = false
lastFrame = false
lastInstantFrame = false
firstInstantFrame = false