enum weaponsAnimationsEnum {
	// Player
	PLAYERPUNCH1, PLAYERPUNCH2,
	PLAYERSWORD1_1, PLAYERSWORD1_2,
	PLAYERSWORD2,
	
	// Enemy1
	ENEMY1ATTACK1, ENEMY1ATTACK2,	ENEMY1ATTACK3,
	
	// Boss2
	BOSS2ATTACK1, BOSS2ATTACK2, BOSS2ATTACK3,
}

global.weaponsAnimationsArray = CreateWeaponsAnimations()



// Todas as armas
enum weaponsEnum {
	// Player
	PLAYERPUNCH, PLAYERSWORD1,	PLAYERSWORD2,
	
	// Enemy1
	ENEMY1SWORD1,
	
	// Boss2
	BOSS2COMBO1, BOSS2COMBO2, BOSS2COMBO3,
}

global.weaponsArray = array_concat(
	CreateWeaponsPlayer(), 
	CreateWeaponsEnemy1(), 
	CreateWeaponsBoss2()
)