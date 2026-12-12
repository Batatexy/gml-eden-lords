objItemId = 0

image_xscale = ((round(random_range(0, 1))) ? (1) : (-1))
facing = image_xscale

verticalSpeed = -2.5 + (random_range(0, 0.5))
horizontalSpeed = 0
moveSpeedValue = 1.25 + (random_range(0, 0.5))
moveSpeed = moveSpeedValue
moveSpeedGain = 0.0150 + (random_range(0, 0.005))

gravityValue = global.gravitySpeed

spawnX = LoadReal("spawnX", x)
spawnY = LoadReal("spawnY", y)

item = LoadReal("item", itemsEnum.STONE1)
sprite_index = global.itemsArray[item].sprite

inAir = false
inWater = 0
inSpike = false

walls = [ObjWall]