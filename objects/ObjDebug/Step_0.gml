x = ObjPlayer.x
y = ObjPlayer.y

if (keyboard_check_pressed(ord("C"))) {
	instance_create_layer(mouse_x, mouse_y, "Arrow", ObjWeaponArrow)
}

if (keyboard_check_pressed(ord("V"))) {
	CreateItem(mouse_x, mouse_y, itemsEnum.STONE1)
}
if (keyboard_check_pressed(ord("B"))) {
	CreateItem(mouse_x, mouse_y, itemsEnum.STONE2)
}
if (keyboard_check_pressed(ord("N"))) {
	CreateItem(mouse_x, mouse_y, itemsEnum.STONE3)
}


if (keyboard_check_pressed(ord("G"))) {
	//room_restart()
	//with (ObjGlobal) {
	//	CreateObject()	
	//}
	global.loading = 1
}

with(ObjPlayer) {
	if (keyboard_check_pressed(ord("H"))) {
		life = lifeValue / 10
		SaveReal("life", life)
	}
	
	if (keyboard_check_pressed(ord("I"))) {
		life = 0
		SaveReal("life", life)
	}
	
	if (keyboard_check_pressed(ord("B"))) {
		souls += 100
		SaveReal("souls", souls)
	}

	if (keyboard_check_pressed(20)) {
		if (state == statesHumanEnum.GOD) { state = statesHumanEnum.FREE }
		else { state = statesHumanEnum.GOD }
	}
}

if (keyboard_check_pressed(ord("O"))) {
	var fpsValue = 0.1
	image_speed = 1 * fpsValue
	game_set_speed(60 * fpsValue, gamespeed_fps)
}

if (keyboard_check_pressed(ord("L"))) {
	var fpsValue = 1
	image_speed = 1 * fpsValue
	game_set_speed(60 * fpsValue, gamespeed_fps)
}



if (keyboard_check_pressed(ord("U"))) {
	showText = !showText; SaveReal("showText", showText);
}

if (keyboard_check_pressed(ord("0"))) {
	level = !level; SaveReal("level", level);
}

if (keyboard_check_pressed(ord("9"))) {
	var wallLabel = "Wall"
	wall = !wall; SaveReal("wall", wall);
	layer_set_visible(wallLabel, wall)
	
	var spikeLabel = "Spike"
	spike = !spike; SaveReal("spike", spike);
	layer_set_visible(spikeLabel, spike)
}

if (keyboard_check_pressed(ord("8"))) {
	var doubleJumpLabel = "DoubleJump"
	doubleJump = !doubleJump; SaveReal("doubleJump", doubleJump);
	layer_set_visible(doubleJumpLabel, doubleJump)
	
	var waterLabel = "Water"
	water = !water; SaveReal("water", water);
	layer_set_visible(waterLabel, water)
}

if (keyboard_check_pressed(ord("7"))) {
	var pathLabel = "Path"
	path = !path; SaveReal("path", path);
	layer_set_visible(pathLabel, path)
}

if (keyboard_check_pressed(ord("6"))) {
	showBars = !showBars; SaveReal("showBars", showBars);
}

if (keyboard_check_pressed(ord("5"))) {
	var backgroundchangeLabel = "BackgroundChange"
	backgroundchange = !backgroundchange; SaveReal("backgroundchange", backgroundchange);
	layer_set_visible(backgroundchangeLabel, backgroundchange)
}

if (keyboard_check_pressed(ord("4"))) {
	var footstepsLabel = "FootSteps"
	footsteps = !footsteps; SaveReal("footsteps", footsteps);
	layer_set_visible(footstepsLabel, footsteps)
}

if (keyboard_check_pressed(ord("3"))) {
	showHitBoxes = !showHitBoxes; SaveReal("showHitBoxes", showHitBoxes);
}

if (keyboard_check_pressed(189)) {
	parallaxDebug = !parallaxDebug; SaveReal("parallaxDebug", parallaxDebug);
}

if (keyboard_check_pressed(187)) {
	vision = !vision; SaveReal("vision", vision);
}

// Colisões
layer_set_visible("Wall", wall)
layer_set_visible("DoubleJump", doubleJump)
layer_set_visible("Water", water)
layer_set_visible("FootSteps", footsteps)
layer_set_visible("Spike", spike)
layer_set_visible("BackgroundChange", backgroundchange)
layer_set_visible("Vision", vision)
layer_set_visible("Path", path)

// Visuais
layer_set_visible("Particles", level)
layer_set_visible("TilesFront1", level)
layer_set_visible("Lighting", level)
layer_set_visible("Chest", level)
layer_set_visible("Campfire", level)
layer_set_visible("InvisibleWall", level)
layer_set_visible("Arrow", level)
layer_set_visible("TilesBack1", level)
layer_set_visible("TilesBack2", level)
layer_set_visible("TilesBack3", level)
layer_set_visible("TilesBack4", level)
layer_set_visible("TilesBack5", level)
layer_set_visible("TilesBack6", level)
layer_set_visible("TilesBack7", level)
//layer_set_visible("BackgroundColor", level)
ObjCamera.parallaxDebug = parallaxDebug




