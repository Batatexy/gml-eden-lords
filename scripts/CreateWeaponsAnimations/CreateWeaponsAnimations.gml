function FindAnimation(weapon = self.weapon, attackSequence = self.attackSequence) {
	return global.weaponsAnimationsArray[global.weaponsArray[weapon[0]].entitySprite[attackSequence]]	
}

function CreateWeaponsAnimations() { return [

// Player
///////////////////////////////////////////////////////////////////////
{
	name: "PlayerPunch1",
	type: weaponTypesEnum.MELEE,
	evasionType: evasionTypesEnum.DEFLECT,
	entitySprite: SprHumanPunch1_1,
	weaponHitbox: SprHumanPunch1_1Hitbox,
	strength: strengthEnum.HORIZONTALLIGHT,
	nextState: [1, 3],
	frameRate: [8, 8, 8, 8, 8, 8, 8, 8],
	frameHit: { instant: false, index: 1 },
},
	
{
	name: "PlayerPunch2",
	type: weaponTypesEnum.MELEE,
	evasionType: evasionTypesEnum.DEFLECT,
	entitySprite: SprHumanPunch1_2,
	weaponHitbox: SprHumanPunch1_2Hitbox,
	strength: strengthEnum.HORIZONTALHEAVY,
	nextState: [3, 6],
	frameRate: [8, 8, 8, 8, 8, 8, 8, 8],
	frameHit: { instant: false, index: 3 },
},
	
{
	name: "PlayerSword1_1",
	type: weaponTypesEnum.MELEE,
	evasionType: evasionTypesEnum.DEFLECT,
	entitySprite: SprHumanAttack2_1,
	weaponHitbox: SprHumanAttack2Hitbox,
	strength: strengthEnum.HORIZONTALLIGHT,
	nextState: [1, 2],
	frameRate: [8, 8, 8, 8, 8, 8, 8, 8],
	frameHit: { instant: false, index: 1 },
},
	
{
	name: "PlayerSword1_2",
	type: weaponTypesEnum.MELEE,
	evasionType: evasionTypesEnum.DEFLECT,
	entitySprite: SprHumanAttack2_2,
	weaponHitbox: SprHumanAttack2Hitbox,
	strength: strengthEnum.HORIZONTALLIGHT,
	nextState: [1, 2],
	frameRate: [8, 8, 8, 8, 8, 8, 8, 8],
	frameHit: { instant: false, index: 1 },
},

{
	name: "PlayerSword2",
	type: weaponTypesEnum.MELEE,
	evasionType: evasionTypesEnum.JUMP,
	entitySprite: SprHumanAttack1_1,
	weaponHitbox: SprHumanAttack2Hitbox,
	strength: strengthEnum.UPBOTTOMLIGHT,
	nextState: [1, 2],
	frameRate: [8, 8, 8, 8, 8, 8, 8, 8],
	frameHit: { instant: false, index: 1 },
},
	
// Enemy1
///////////////////////////////////////////////////////////////////////

{
	name: "Enemy1Attack1",
	type: weaponTypesEnum.MELEE,
	evasionType: evasionTypesEnum.DEFLECT,
	entitySprite: SprEnemy1Attack1,
	weaponHitbox: SprEnemy1Attack1Hitbox,
	strength: strengthEnum.HORIZONTALLIGHT,
	nextState: [4, 5],
	frameRate: [6, 8, 8, 8, 8, 8, 8, 8, 8, 8],
	frameHit: { instant: false, index: 4, },
},

{
	name: "Enemy1Attack2",
	type: weaponTypesEnum.MELEE,
	evasionType: evasionTypesEnum.DEFLECT,
	entitySprite: SprEnemy1Attack2,
	weaponHitbox: SprEnemy1Attack2Hitbox,
	strength: strengthEnum.HORIZONTALLIGHT,
	nextState: [3, 5],
	frameRate: [10, 9, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8],
	frameHit: { instant: false, index: 3, },
},

{
	name: "Enemy1Attack3",
	type: weaponTypesEnum.MELEE,
	evasionType: evasionTypesEnum.DEFLECT,
	entitySprite: SprEnemy1Attack3,
	weaponHitbox: SprEnemy1Attack3Hitbox,
	strength: strengthEnum.HORIZONTALHEAVY,
	nextState: [4, 7],
	frameRate: [8, 8, 8, 8, 16, 8, 8, 8, 8, 8, 8, 8, 8, 8],
	frameHit: { instant: false, index: 4, },
},

// Boss2
///////////////////////////////////////////////////////////////////////

{
	name: "Boss2Attack1",
	type: weaponTypesEnum.MELEE,
	evasionType: evasionTypesEnum.DEFLECT,
	entitySprite: SprBoss2Attack1,
	weaponHitbox: SprBoss2Attack1Hitbox,
	strength: strengthEnum.HORIZONTALHEAVY,
	nextState: [5, 8],
	frameRate: [8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8],
	frameHit: { instant: false, index: 5 },
},

{
	name: "Boss2Attack2",
	type: weaponTypesEnum.MELEE,
	evasionType: evasionTypesEnum.ROLL,
	entitySprite: SprBoss2Attack2,
	weaponHitbox: SprBoss2Attack2Hitbox,
	strength: strengthEnum.HORIZONTALLIGHT,
	nextState: [1, 4],
	frameRate: [8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8],
	frameHit: {	instant: false, index: 1, },
},

{
	name: "Boss2Attack3",
	type: weaponTypesEnum.MELEE,
	evasionType: evasionTypesEnum.JUMP,
	entitySprite: SprBoss2Attack3,
	weaponHitbox: SprBoss2Attack3Hitbox,
	strength: strengthEnum.BOTTOMUPHEAVY,
	nextState: [1, 5],
	frameRate: [8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8, 8],
	frameHit: { instant: false, index: 1, },
},


]}