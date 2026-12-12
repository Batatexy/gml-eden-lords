function CreateWeaponsEnemy1() { return [

{
	name: "Enemy1Combo1",
	entitySprite: [
		weaponsAnimationsEnum.ENEMY1ATTACK1, 
		weaponsAnimationsEnum.ENEMY1ATTACK2, 
		weaponsAnimationsEnum.ENEMY1ATTACK3
	],
	stamina: [10, 10, 20],
	damage: [10, 10, 20],
	defense: 0.75,
	
	soundSwing: [
		[SndSword1, SndSword2],
		[SndSword1, SndSword2],
		[SndSword1, SndSword2],
	],
	soundHit: [
		[SndSword3, SndSword4],
		[SndSword3, SndSword4],
		[SndSword3, SndSword4],
	],
},

]}