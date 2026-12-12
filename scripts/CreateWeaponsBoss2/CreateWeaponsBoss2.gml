function CreateWeaponsBoss2() { return [
	
{
	name: "Boss2Combo1",
	entitySprite: [
		weaponsAnimationsEnum.BOSS2ATTACK3, 
		weaponsAnimationsEnum.BOSS2ATTACK2, 
		weaponsAnimationsEnum.BOSS2ATTACK3, 
		weaponsAnimationsEnum.BOSS2ATTACK2
	],
	stamina: [10, 10, 10, 10],
	damage: [10, 10, 10, 10],
	defense: 0.75,
	
	soundSwing: [
		[SndPunch1, SndPunch2, SndPunch3, SndPunch4],
		[SndPunch1, SndPunch2, SndPunch3, SndPunch4],
		[SndPunch1, SndPunch2, SndPunch3, SndPunch4],
		[SndPunch1, SndPunch2, SndPunch3, SndPunch4],
	],
	soundHit: [
		[SndPunch6, SndPunch7, SndPunch8, SndPunch9],
		[SndPunch6, SndPunch7, SndPunch8, SndPunch9],
		[SndPunch6, SndPunch7, SndPunch8, SndPunch9],
		[SndPunch6, SndPunch7, SndPunch8, SndPunch9],
	],
},

{
	name: "Boss2Combo2",
	entitySprite: [
		weaponsAnimationsEnum.BOSS2ATTACK1, 
		weaponsAnimationsEnum.BOSS2ATTACK2, 
		weaponsAnimationsEnum.BOSS2ATTACK3
	],
	stamina: [10, 10, 10],
	damage: [10, 10, 10],
	defense: 0.75,
	
	soundSwing: [
		[SndPunch1, SndPunch2, SndPunch3, SndPunch4],
		[SndPunch1, SndPunch2, SndPunch3, SndPunch4],
		[SndPunch1, SndPunch2, SndPunch3, SndPunch4],
	],
	soundHit: [
		[SndPunch6, SndPunch7, SndPunch8, SndPunch9],
		[SndPunch6, SndPunch7, SndPunch8, SndPunch9],
		[SndPunch6, SndPunch7, SndPunch8, SndPunch9],
	],
},

{
	name: "Boss2Combo3",
	entitySprite: [
		weaponsAnimationsEnum.BOSS2ATTACK3, 
		weaponsAnimationsEnum.BOSS2ATTACK2,
		weaponsAnimationsEnum.BOSS2ATTACK3
	],
	stamina: [10, 10, 10],
	damage: [10, 10, 10],
	defense: 0.75,
	
	soundSwing: [
		[SndPunch1, SndPunch2, SndPunch3, SndPunch4],
		[SndPunch1, SndPunch2, SndPunch3, SndPunch4],
		[SndPunch1, SndPunch2, SndPunch3, SndPunch4],
	],
	soundHit: [
		[SndPunch6, SndPunch7, SndPunch8, SndPunch9],
		[SndPunch6, SndPunch7, SndPunch8, SndPunch9],
		[SndPunch6, SndPunch7, SndPunch8, SndPunch9],
	],
},

]}