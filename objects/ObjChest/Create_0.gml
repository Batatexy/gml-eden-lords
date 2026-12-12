open = LoadReal("open", false)
if (open) { image_index = image_number - 1 }
chestTimerValue = 5
chestTimer = 0
image_speed = 0

objLight = instance_create_layer(x + 10, y - 10, "Lighting", ObjLight)
objLight.type = lightTypesEnum.CHEST
objLight.image_xscale = 2
objLight.image_yscale = 2

item = itemsEnum.STONE1