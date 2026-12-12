function CreateWeaponsPlayer() { return [

{
	name: "PlayerPunch",
	entitySprite: [
		weaponsAnimationsEnum.PLAYERPUNCH1, 
		weaponsAnimationsEnum.PLAYERPUNCH2
	],
	stamina: [10, 20],
	damage: [10, 20],
	defense: 0.75,
	
	soundSwing: [
		[SndPunch1, SndPunch2, SndPunch3, SndPunch4],
		[SndPunch1, SndPunch2, SndPunch3, SndPunch4],
	],
	soundHit: [
		[SndPunch6, SndPunch7, SndPunch8, SndPunch9],
		[SndPunch6, SndPunch7, SndPunch8, SndPunch9],
	],
},

{
	name: "PlayerSword1",
	entitySprite: [
		weaponsAnimationsEnum.PLAYERSWORD1_1, 
		weaponsAnimationsEnum.PLAYERSWORD1_2
	],
	weaponSprite: SprSword2,
	stamina: [10, 10],
	damage: [15, 15],
	defense: 0.6,
	
	soundSwing: [
		[SndSword1, SndSword2],
		[SndSword1, SndSword2]
	],
	soundHit: [
		[SndSword3, SndSword4],
		[SndSword3, SndSword4],
	],
},

{
	name: "PlayerSword2",
	entitySprite: [
		weaponsAnimationsEnum.PLAYERSWORD2, 
		weaponsAnimationsEnum.PLAYERSWORD2
	],
	weaponSprite: SprSword1,
	stamina: [20, 20],
	damage: [10, 10],
	defense: 0.3,
	
	soundSwing: [
		[SndSword1, SndSword2],
		[SndSword1, SndSword2],
	],
	soundHit: [
		[SndSword3, SndSword4],
		[SndSword3, SndSword4],
	],
},

]}

