if (place_meeting(x, y, ObjPlayer)) {
	if (dynamicHorizontal) {
		volumeHorizontal = DynamicVolume(bbox_left, bbox_right, ObjPlayer.x)
	}
	
	if (dynamicVertical) {
		volumeVertical = DynamicVolume(bbox_top, bbox_bottom, ObjPlayer.y)
	}
		
	audio_sound_gain(sound, ((volumeHorizontal < volumeVertical) ? (volumeHorizontal) : (volumeVertical)) 
	* global.settings.volumeAmbient * global.settings.volumeGeneral, timer)
} else {
	audio_sound_gain(sound, 0, timer)
}




function DynamicVolume(firstPosition, secondPosition, playerPosition) {
	var volume = 1
	
	var left = firstPosition
	var right = secondPosition
	var size = (right - left)
	var middle = left + (size / 2)
		
	var middleRight = right - (size / 4)
	var middleLeft = left + (size / 4)
		
	var middleRight1 = right - (size / 8)
	var middleLeft1 = left + (size / 8)
		
	var middleRight2 = middle + (size / 8)
	var middleLeft2 = middle - (size / 8)
		
	if      ((playerPosition > left         and playerPosition < middleLeft1) or 
			 (playerPosition > middleRight1 and playerPosition < right)) { volume = 0.1 }  
					
	else if ((playerPosition >= middleLeft1 and playerPosition < middleLeft) or 
			  (playerPosition > middleRight and playerPosition <= middleRight1)) { volume = 0.35 }  
					 
	else if ((playerPosition >= middleLeft and playerPosition < middleLeft2) or 
			(playerPosition > middleRight2 and playerPosition <= middleRight)) { volume = 0.65 }  
					 
	else if (playerPosition >= middleLeft2 and playerPosition <= middleRight2) { volume = 1 }  
	
	return volume
}