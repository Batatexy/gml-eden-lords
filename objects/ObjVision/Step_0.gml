if (global.pause == 0) {
	speed = spd
	deathTimer--

	if (place_meeting(x, y, ObjWall) or deathTimer < 0 or instance.facing != facing or instance.playerDetected != 0) {
		instance_destroy()
	}

	if (place_meeting(x, y, ObjPlayer)) {
		with (instance) {
			playerDetected = true; SaveReal("playerDetected", playerDetected = true);
		}
		instance_destroy()
	}
} else { speed = 0 }