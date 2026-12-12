enum soundsEnum {
	BLOCK,
	DEFLECT,
	MEGADEFLECT,
	
	GRASSSTEP,
	GRASSSTEPIMPACT,
	
	STONESTEP,
	STONESTEPIMPACT,
	
	SOFTSTEP,
	SOFTSTEPIMPACT,
	
	INVISIBLEWALL,
	
	PUNCH,
	PUNCHIMPACT,
	
	OPENCHEST,
	
	SWAP,
	PICKUP,
	DROP,
	
	JUMPWATER
}
sounds = [
	[
		CopyrightSndBlock1,
		CopyrightSndBlock2,
		CopyrightSndBlock3,
		CopyrightSndBlock4
	],
	[
		CopyrightSndParry1,
		CopyrightSndParry2,
		CopyrightSndParry3,
		CopyrightSndParry4,
		CopyrightSndParry5,
		CopyrightSndParry6,
	],
	[
		CopyrightSndMegaParry1,
		CopyrightSndMegaParry2,
		CopyrightSndMegaParry3,
	],
	[
		SndGrass1,
		SndGrass3,
		SndGrass7,
		SndGrass13,
		SndGrass14,
		SndGrass15,
		
	],
	[
		SndGrass4,
		SndGrass6,
		SndGrass9,
		SndGrass11,
		SndGrass12,
		SndGrass16,
	],
	[
		SndStone1,
		SndStone2,
		SndStone3,
		SndStone4,
		SndStone5,
		SndStone6,
		SndStone7,
		SndStone8,
		SndStone10,
		SndStone12,
		SndStone14,
		SndStone16,
		SndStone18,
		SndStone19,
		SndStone20,
		SndStone21,
		SndStone22,
	],
	[
		SndStone9,
		SndStone11,
		SndStone13,
		SndStone15,
		SndStone17,
		SndStone23,
	],
	[
		SndSoft1,
		SndSoft2,
		SndSoft3,
		SndSoft4,
		SndSoft5,
		SndSoft6,
		SndSoft7,
		SndSoft8,
		SndSoft9,
		SndSoft10,
		SndSoft11,
	],
	[
		SndSoft12,
		SndSoft13,
	],
	[
		CopyrightSndInvisibleWall,
	],
	[
		SndPunch1,
	],
	[
		SndPunch1,
	],
	[
		SndChestOpen1,
		SndChestOpen2,
		SndChestOpen3,
		SndChestOpen4,
		SndChestOpen5,
		SndChestOpen6,
		SndChestOpen7,
		SndChestOpen8,
	],
	[
		SndSwap1,
		SndSwap2,
		SndSwap3,
		SndSwap4,
	],
	[
		SndPickup1,
		SndPickup2,
	],
	[
		SndDrop1,
		SndDrop2,
		SndDrop3,
	],
	[
		SndJumpWater1,
		SndJumpWater2,
		SndJumpWater3,
	],
]


// Fade out music over 2 seconds (2000 milliseconds)
volumeValue = 0.025
time = 1

enum ambientsEnum {
	FOREST,
	FORESTLOW,
	CAVE,
	WATERFALL1,
	WATERFALL2,
	UNDERWATER,
	CAMPFIRE,
}
ambients = [
	{ sound: SndAmbientForest, volume: 1 },
	{ sound: SndAmbientForestLow, volume: 0.5 },
	{ sound: SndAmbientCave, volume: 0.25 },
	{ sound: SndWaterFall1, volume: 0.05 },
	{ sound: SndWaterFall2, volume: 0.1 },
	{ sound: SndUnderWater, volume: 0.5 },
	{ sound: SndCampFire, volume: 1 },
]

musics = [
	
]
