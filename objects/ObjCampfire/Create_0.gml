lit = LoadReal("lit", 0)
fireIndex = 0
fireTimerValue = 7
fireTimer = 0
image_speed = 0

soundCreated = false

if (lit == 2) {
	CreateAmbientSound(25, ObjSounds.ambients[ambientsEnum.CAMPFIRE].sound, true, true)
}