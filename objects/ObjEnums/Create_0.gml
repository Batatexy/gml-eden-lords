// Estados para human
enum statesHumanEnum {
	GOD,
	FREE,
	ROLL,
	POSTROLL,
	LEDGE,
	PRECLIMB,
	CLIMB,
	PREATTACK,
	ATTACK,
	POSTATTACK,
	PREBLOCK,
	BLOCK,
	POSTBLOCK,
	DEFLECT,
	LAND,
	DEATH,
	PRESWING,
	SWING,
	HURT,
	PRESIT,
	SIT,
	POSTSIT,
	PREUSEITEM,
	USEITEM,
	POSTUSEITEM,
	PRECHANGEWEAPON,
	POSTCHANGEWEAPON,
	PREOPENCHEST,
	OPENCHEST,
	PREUSEGLASSES,
	USEGLASSES,
	POSTUSEGLASSES,
	GRABITEM,
}

// Sprites para Human
enum spritesHumanEnum {
	IDLE,
	WALK,
	RUN,
	JUMP,
	LEDGE,
	PRECLIMB,
	CLIMB,
	ROLL,
	AIRSPIN,
	LAND,
	DEATH,
	DEATHFALL,
	WALLSLIDE,
	GRABITEMFLOOR,
	PREBLOCK,
	BLOCK,
	POSTBLOCK,
	DEFLECT,
	PRESIT,
	SIT,
	POSTSIT,
	PREUSEITEM,
	USEITEM,
	POSTUSEITEM,
	PRECHANGEWEAPON,
	POSTCHANGEWEAPON,
	OPENCHEST,
	PREUSEGLASSES,
	USEGLASSES,
	POSTUSEGLASSES,
}

// Skills
enum skillsHumanEnum {
	LEDGE,
	WALLJUMP,
	DOUBLEJUMP,
}

// Tipos de objetos interativos
enum interactTypesEnum {
	ATTACK,
	INTERACT,
	DEPENDENTVARIABLE,
}

// Tipos de iluminação
enum lightTypesEnum {
	NOONE,
	TORCH,
	WINDOW,
	CHEST,
	WATER,
}

// Backgrounds com parallax
enum backgroundsEnum {
	FOREST1,
	CAVE1,
}

// Tipos de paredes invisiveis
enum invisibleWallTypesEnum {
	NOONE,
	ROLLORATTACK,
	INTERACT,
}

// Tipos de dano
enum hurtTypesEnum {
	NOONE,
	SPIKE,
	WEAPON,
}

// Tipos de armas
enum weaponTypesEnum {
	MELEE,
	BOW,
}

// Tipos de força dos ataques
enum strengthEnum {
	HORIZONTALLIGHT,
	HORIZONTALHEAVY,
	
	UPBOTTOMLIGHT,
	UPBOTTOMHEAVY,
	
	BOTTOMUPHEAVY,
}

// Tipos de evasões
enum evasionTypesEnum {
	DEFLECT,
	ROLL,
	JUMP,
}