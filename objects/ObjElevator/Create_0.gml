elevatorInstance = noone

// 0 = stop, 1=up, -1=down


moveSpeedGain = 0.075
moveSpeedMaxPossible = 2
moveSpeedMinPossible = 0.25

moveSpeed = 0

isMoving = false

spriteIndex = SprElevator1

x = LoadReal("lastX", x)
y = LoadReal("lastY", y)
movingDirection = LoadReal("movingDirection", 1)