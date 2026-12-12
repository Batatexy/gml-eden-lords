event_inherited()

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

// Arma nas costas
var weaponBackX = 0
var weaponBackY = 0
var weaponBackAngle = 0


var weaponBackWillDraw = true
switch (sprite_index) {
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanIdle): {
		weaponBackAngle = 225
		switch (image_index) {
			case 0: {
				weaponBackX = -4
				weaponBackY = 23
				break
			}
			case 1: {
				weaponBackX = -4
				weaponBackY = 22
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanUseItem):
	case (SprHumanChangeWeapon):
	case (SprHumanUseGlasses): {
		weaponBackAngle = 225
		weaponBackX = -4
		weaponBackY = 23
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanWalk): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 200
				weaponBackX = -3
				weaponBackY = 22
				break
			}
			case 1: {
				weaponBackAngle = 180
				weaponBackX = -3
				weaponBackY = 23
				break
			}
			case 2: {
				weaponBackAngle = 160
				weaponBackX = -2
				weaponBackY = 22
				break
			}
			case 3: {
				weaponBackAngle = 155
				weaponBackX = -2
				weaponBackY = 21
				break
			}
			case 4: {
				weaponBackAngle = 165
				weaponBackX = -3
				weaponBackY = 22
				break
			}
			case 5: {
				weaponBackAngle = 170
				weaponBackX = -2
				weaponBackY = 23
				break
			}
			case 6: {
				weaponBackAngle = 185
				weaponBackX = -2
				weaponBackY = 22
				break
			}
			case 7: {
				weaponBackAngle = 190
				weaponBackX = -2
				weaponBackY = 22
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanRun):
	case (SprHumanRunWeaponInHands): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 170
				weaponBackX = 0
				weaponBackY = 23
				break
			}
			case 1: {
				weaponBackAngle = 180
				weaponBackX = 1
				weaponBackY = 23
				break
			}
			case 2: {
				weaponBackAngle = 190
				weaponBackX = 0
				weaponBackY = 24
				break
			}
			case 3: {
				weaponBackAngle = 170
				weaponBackX = 1
				weaponBackY = 24
				break
			}
			case 4: {
				weaponBackAngle = 160
				weaponBackX = 0
				weaponBackY = 23
				break
			}
			case 5: {
				weaponBackAngle = 150
				weaponBackX = 0
				weaponBackY = 23
				break
			}
			case 6: {
				weaponBackAngle = 140
				weaponBackX = 0
				weaponBackY = 24
				break
			}
			case 7: {
				weaponBackAngle = 150
				weaponBackX = 0
				weaponBackY = 24
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanRoll): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 150
				weaponBackX = 2
				weaponBackY = 21
				break
			}
			case 1: {
				weaponBackAngle = 130
				weaponBackX = 2
				weaponBackY = 21
				break
			}
			case 2: {
				weaponBackAngle = 50
				weaponBackX = 11
				weaponBackY = 9
				break
			}
			case 3: {
				weaponBackAngle = 270
				weaponBackX = -9
				weaponBackY = 1
				break
			}
			case 4: {
				weaponBackAngle = 260
				weaponBackX = -11
				weaponBackY = 5
				break
			}
			case 5: {
				weaponBackAngle = 200
				weaponBackX = -7
				weaponBackY = 20
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanAirSpin): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 150
				weaponBackX = 2
				weaponBackY = 21
				break
			}
			case 1: {
				weaponBackAngle = 130
				weaponBackX = 2
				weaponBackY = 21
				break
			}
			case 2: {
				weaponBackAngle = 40
				weaponBackX = 11
				weaponBackY = 14
				break
			}
			case 3: {
				weaponBackAngle = 300
				weaponBackX = 5
				weaponBackY = 8
				break
			}
			case 4: {
				weaponBackAngle = 260
				weaponBackX = -5
				weaponBackY = 8
				break
			}
			case 5: {
				weaponBackAngle = 240
				weaponBackX = -7
				weaponBackY = 15
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanJump): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 225
				weaponBackX = -5
				weaponBackY = 27
				break
			}
			case 1: {
				weaponBackAngle = 225
				weaponBackX = -5
				weaponBackY = 29
				break
			}
			case 2: {
				weaponBackAngle = 225
				weaponBackX = -5
				weaponBackY = 27
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanLedge):
	case (SprHumanLedgeWeaponInHands):{
		switch (image_index) {
			case 0: {
				weaponBackAngle = 170
				weaponBackX = -8
				weaponBackY = 12
				break
			}
			case 1: {
				weaponBackAngle = 180
				weaponBackX = -7
				weaponBackY = 13
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanClimbPre):
	case (SprHumanClimbPreWeaponInHands):{
		weaponBackAngle = 170
		weaponBackX = -8
		weaponBackY = 21
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanClimb): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 160
				weaponBackX = -5
				weaponBackY = 19
				break
			}
			case 1: {
				weaponBackAngle = 140
				weaponBackX = 1
				weaponBackY = 20
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanLand): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 235
				weaponBackX = -3
				weaponBackY = 20
				break
			}
			case 1: case 2: {
				weaponBackAngle = 245
				weaponBackX = -3
				weaponBackY = 15
				break
			}
			case 3: case 4: {
				weaponBackAngle = 235
				weaponBackX = -4
				weaponBackY = 17
				break
			}
			case 5: {
				weaponBackAngle = 230
				weaponBackX = -4
				weaponBackY = 20
				break
			}
			case 6: {
				weaponBackAngle = 225
				weaponBackX = -4
				weaponBackY = 22
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanBlockPre): {
		weaponBackAngle = 225
		weaponBackX = -4
		weaponBackY = 22
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanBlock):
	case (SprHumanBlockDeflect):{
		weaponBackAngle = 225
		weaponBackX = -4
		weaponBackY = 21
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanDeath): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 170
				weaponBackX = -4
				weaponBackY = 21
				break
			}
			case 1: {
				weaponBackAngle = 165
				weaponBackX = -2
				weaponBackY = 18
				break
			}
			case 2: case 3: {
				weaponBackAngle = 165
				weaponBackX = -2
				weaponBackY = 17
				break
			}
			case 4: {
				weaponBackAngle = 140
				weaponBackX = 8
				weaponBackY = 14
				break
			}
			case 5: {
				weaponBackAngle = 90
				weaponBackX = 11
				weaponBackY = 3
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanDeathFall): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 245
				weaponBackX = -4
				weaponBackY = 15
				break
			}
			case 1: {
				weaponBackAngle = 265
				weaponBackX = -6
				weaponBackY = 7
				break
			}
			case 2: {
				weaponBackWillDraw = false
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanGrabItem): {
		switch (image_index) {
			case 0: case 5: {
				weaponBackAngle = 225
				weaponBackX = -3
				weaponBackY = 20
				break
			}
			case 1: case 4: {
				weaponBackAngle = 170
				weaponBackX = 2
				weaponBackY = 17
				break
			}
			case 2: case 3: {
				weaponBackAngle = 160
				weaponBackX = 2
				weaponBackY = 14
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanWallSlide): {
		weaponBackAngle = 180
		weaponBackX = -3
		weaponBackY = 25
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanSit): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 170
				weaponBackX = -1
				weaponBackY = 19
				break
			}
			case 1: {
				weaponBackAngle = 160
				weaponBackX = 1
				weaponBackY = 15
				break
			}
			case 2: {
				weaponBackAngle = 200
				weaponBackX = -5
				weaponBackY = 12
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanAttack1_1): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 170
				weaponBackX = 1
				weaponBackY = 21
				break
			}
			case 1: {
				weaponBackAngle = 160
				weaponBackX = 3
				weaponBackY = 21
				break
			}
			case 2: {
				weaponBackAngle = 150
				weaponBackX = 4
				weaponBackY = 20
				break
			}
			case 3: {
				weaponBackAngle = 145
				weaponBackX = 7
				weaponBackY = 19
				break
			}
			case 4: {
				weaponBackAngle = 140
				weaponBackX = 8
				weaponBackY = 18
				break
			}
			case 5: {
				weaponBackAngle = 160
				weaponBackX = 1
				weaponBackY = 21
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanAttack2_1): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 170
				weaponBackX = 2
				weaponBackY = 22
				break
			}
			case 1: {
				weaponBackAngle = 140
				weaponBackX = 8
				weaponBackY = 18
				break
			}
			case 2: {
				weaponBackAngle = 135
				weaponBackX = 8
				weaponBackY = 19
				break
			}
			case 3: {
				weaponBackAngle = 135
				weaponBackX = 9
				weaponBackY = 20
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanAttack2_2): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 135
				weaponBackX = 8
				weaponBackY = 19
				break
			}
			case 1: {
				weaponBackAngle = 140
				weaponBackX = 8
				weaponBackY = 18
				break
			}
			case 2: case 3: {
				weaponBackAngle = 170
				weaponBackX = 2
				weaponBackY = 22
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanAttack3): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 210
				weaponBackX = -4
				weaponBackY = 20
				break
			}
			case 1: {
				weaponBackAngle = 120
				weaponBackX = 12
				weaponBackY = 18
				break
			}
			case 2: {
				weaponBackAngle = 150
				weaponBackX = 4
				weaponBackY = 19
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanPunch1_1): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 225
				weaponBackX = -4
				weaponBackY = 21
				break
			}
			case 1: {
				weaponBackAngle = 160
				weaponBackX = 6
				weaponBackY = 20
				break
			}
			case 2: {
				weaponBackAngle = 160
				weaponBackX = 6
				weaponBackY = 20
				break
			}
			case 3: {
				weaponBackAngle = 200
				weaponBackX = -1
				weaponBackY = 21
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanPunch1_2): {
		switch (image_index) {
			case 0: {
				weaponBackAngle = 225
				weaponBackX = -4
				weaponBackY = 21
				break
			}
			case 1: {
				weaponBackAngle = 225
				weaponBackX = -6
				weaponBackY = 19
				break
			}
			case 2: {
				weaponBackAngle = 225
				weaponBackX = -5
				weaponBackY = 20
				break
			}
			case 3: {
				weaponBackAngle = 150
				weaponBackX = 19
				weaponBackY = 20
				break
			}
			case 4: {
				weaponBackAngle = 140
				weaponBackX = 20
				weaponBackY = 19
				break
			}
			case 5: {
				weaponBackAngle = 150
				weaponBackX = 15
				weaponBackY = 22
				break
			}
			case 6: {
				weaponBackAngle = 180
				weaponBackX = 7
				weaponBackY = 22
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	default: { weaponBackWillDraw = false }
}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

// Cabeça
var maskX = 0
var maskY = 0
var maskAngle = 0
var maskWillDraw = true
switch (sprite_index) {
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanIdle): {
		switch (image_index) {
		    case 0: case 1: {
				maskX = 2
				maskY = 26
		        break
			}
		    case 2: case 3: {
				maskX = 2
				maskY = 25
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanWalk): {
		switch (image_index) {
			case 0: case 2: case 4: case 6: {
				maskX = 1
				maskY = 25
				break
			}
			case 1: case 5: {
				maskX = 1
				maskY = 26
				break
			}
			case 3: case 7: {
				maskX = 2
				maskY = 24
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanRun): case (SprHumanRunWeaponInHands): {
		switch (image_index) {
			case 0: {
				maskX = 5
				maskY = 24
				break
			}
			case 1: {
				maskX = 5
				maskY = 25
				break
			}
			case 2: case 3: {
				maskX = 4
				maskY = 27
				break
			}
			case 4: {
				maskX = 5
				maskY = 24
				break
			}
			case 5: {
				maskX = 5
				maskY = 25
				break
			}
			case 6: case 7: {
				maskX = 5
				maskY = 27
				break
			}  
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanJump): {
		switch (image_index) {
			case 0: {
				maskY = 30
				break
			}
			case 1: {
				maskY = 32
				break
			}
			case 2: {
				maskY = 29
				break
			}  
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanDeath): {
		switch (image_index) {
			case 0: {
				maskX = -2
				maskY = 25
				break
			}
			case 1: {
				maskY = 22
				break
			}
			case 2: case 3: {
				maskX = 1
				maskY = 19
				break
			}
			case 4: {
				maskX = 13
				maskY = 14
				break
			}   
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanDeathFall): {
		switch (image_index) {
			case 0: {
				maskX = 3
				maskY = 15
				break
			} 
			case 1: {
				maskWillDraw = false
				break
			} 
			case 2: {
				maskWillDraw = false
				break
			} 
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanRoll): {
		switch (image_index) {
			case 0: {
				maskX = 7
				maskY = 18
				break
			}
			case 1: {
				maskX = 5
				maskY = 20
				break
			}
			case 2: {
				maskX = 8
				maskY = 7
				maskAngle = 270
				break
			}
			case 3: {
				maskX = -8
				maskY = 4
				maskAngle = 90
				break
			}
			case 4: {
				maskX = -12
				maskY = 10
				break
			}
			case 5: {
				maskX = -7
				maskY = 21
				break
			}
			case 6: {
				maskX = 1
				maskY = 20
				break
			}  
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanAirSpin): {
		switch (image_index) {
			case 0: {
				maskX = 7
				maskY = 18
				break
			}
			case 1: {
				maskX = 5
				maskY = 20
				break
			}
			case 2: {
				maskX = 11
				maskY = 11
				maskAngle = 270
				break
			}
			case 3: {
				maskX = 3
				maskY = 6
				maskAngle = 180
				break
			}
			case 4: {
				maskX = -6
				maskY = 12
				maskAngle = 90
				break
			}
			case 5: {
				maskX = -4
				maskY = 20
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanLedge): case (SprHumanLedgeWeaponInHands): {
		switch (image_index) {
	        case 0: {
				maskX = -6
				maskY = 14
			 	break
		 	}
	        case 1: {
				maskX = -4
				maskY = 14
		        break
		 	}
	    } break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanClimbPre): case (SprHumanClimbPreWeaponInHands): {
		maskX = -3
		maskY = 20
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanClimb): {
		switch (image_index) {
	        case 0: {
				maskX = -2
				maskY = 18
		 		break
			}
	        case 1: {
				maskX = 6
				maskY = 19
		        break
		 	}
	    } break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanLand): {
		switch (image_index) {
		    case 0: {
				maskX = 2
				maskY = 22
		        break
			}
			case 1: case 2: {
				maskX = 3
				maskY = 14
		        break
			}
			case 3: case 4: {
				maskX = 3
				maskY = 17
		        break
			}
			case 5: {
				maskX = 2
				maskY = 23
		        break
			}
			case 6: {
				maskX = 2
				maskY = 25
		        break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanWallSlide): {
		maskY = 28
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanPunch1_1): {
		switch (image_index) {
	        case 0: {
				maskY = 25
			 	break
		 	}
			case 1: case 2: {
				maskX = 8
				maskY = 22
			 	break
		 	}
			case 3: {
				maskX = 2
				maskY = 24
			 	break
		 	}
	    } break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanPunch1_2): {
		switch (image_index) {
	        case 0: {
				maskY = 25
			 	break
		 	}
			case 1: {
				maskX = -3
				maskY = 23
			 	break
		 	}
			case 2: {
				maskX = -2
				maskY = 24
			 	break
		 	}
			case 3: {
				maskX = 11
				maskY = 19
			 	break
		 	}
			case 4: {
				maskX = 11
				maskY = 18
			 	break
		 	}
			case 5: {
				maskX = 7
				maskY = 21
			 	break
		 	}
			case 6: {
				maskX = -2
				maskY = 25
			 	break
		 	}
	    } break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanAttack2_1): {
		switch (image_index) {
	        case 0: {
				maskX = 5
				maskY = 24
			 	break
		 	}
			case 1: {
				maskX = 12
				maskY = 20
			 	break
		 	}
			case 2: {
				maskX = 13
				maskY = 21
			 	break
		 	}
			case 3: {
				maskX = 14
				maskY = 22
			 	break
		 	}
	    } break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanAttack2_2): {
		switch (image_index) {
	        case 0: {
				maskX = 14
				maskY = 22
			 	break
		 	}
			case 1: {
				maskX = 12
				maskY = 20
			 	break
		 	}
			case 2: case 3: {
				maskX = 5
				maskY = 24
			 	break
		 	}
	    } break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanAttack1_1): {
		switch (image_index) {
	        case 0: {
				maskX = 3
				maskY = 24
			 	break
		 	}
			case 1: {
				maskX = 5
				maskY = 24
			 	break
		 	}
			case 2: {
				maskX = 8
				maskY = 21
			 	break
		 	}
			case 3: {
				maskX = 11
				maskY = 20
			 	break
		 	}
			case 4: {
				maskX = 12
				maskY = 19
			 	break
		 	}
			case 5: {
				maskX = 4
				maskY = 24
			 	break
		 	}
	    } break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanAttack3): {
		switch (image_index) {
	        case 0: {
				maskY = 21
			 	break
		 	}
			case 1: {
				maskX = 18
				maskY = 17
			 	break
		 	}
			case 2: {
				maskX = 9
				maskY = 22
			 	break
		 	}
	    } break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanBlockPre): {
		maskX = 2
		maskY = 25
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanBlock): {
		maskX = 2
		maskY = 23
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanBlockDeflect): {
		maskX = 2
		maskY = 23
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanSit): {
		switch (image_index) {
		    case 0: {
				maskX = 2
				maskY = 22
		        break
			}
			case 1: {
				maskX = 3
				maskY = 14
		        break
			}
			case 2: {
				maskX = -3
				maskY = 16
		        break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanUseItem): 
	case (SprHumanUseGlasses): {
		maskX = 2
		maskY = 26
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanChangeWeapon): {
		maskX = 2
		maskY = 26
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanGrabItem): {
		switch (image_index) {
		    case 0: {
				maskX = 2
				maskY = 22
		        break
			}
			case 1: {
				maskX = 5
				maskY = 17
		        break
			}
			case 2: case 3: {
				maskX = 6
				maskY = 15
		        break
			}
		    case 4: {
				if (lastGrabItem != noone) {
					lastGrabItem.x = X + (6 * image_xscale)
					lastGrabItem.y = Y - 3
					lastGrabItem.inWater = 0
					lastGrabItem.inAir = false
					lastGrabItem.gravityValue = 0
				}
				maskX = 5
				maskY = 17
				break
			}
			case 5: {
				if (lastGrabItem != noone) {
					lastGrabItem.x = X + (9 * image_xscale)
					lastGrabItem.y = Y - 8
					lastGrabItem.inWater = 0
					lastGrabItem.inAir = false
					lastGrabItem.gravityValue = 0
				}
				maskX = 2
				maskY = 23
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	default: { maskWillDraw = false }
}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

// Arma na mão
var weaponHandX = 0
var weaponHandY = 0
var weaponHandAngle = 0
var weaponHandWillDraw = true
switch (sprite_index) {
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanIdle): {
		weaponHandX = -4
		weaponHandY = 12
		weaponHandAngle = 270
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanWalk): {
		switch (image_index) {
			case 0: {
				weaponHandX = -3
				weaponHandY = 10
				weaponHandAngle = 265
				break
			}
			case 1: {
				weaponHandX = 5
				weaponHandY = 11
				weaponHandAngle = 275
				break
			}
			case 2: {
				weaponHandX = 8
				weaponHandY = 11
				weaponHandAngle = 280
				break
			}
			case 3: {
				weaponHandX = 8
				weaponHandY = 10
				weaponHandAngle = 275
				break
			}
			case 4: {
				weaponHandX = 4
				weaponHandY = 9
				weaponHandAngle = 270
				break
			}
			case 5: {
				weaponHandX = -2
				weaponHandY = 11
				weaponHandAngle = 270
				break
			}
			case 6: {
				weaponHandX = -7
				weaponHandY = 11
				weaponHandAngle = 265
				break
			}
			case 7: {
				weaponHandX = -7
				weaponHandY = 11
				weaponHandAngle = 260
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanRunWeaponInHands): {
		switch (image_index) {
			case 0: {
				weaponHandX = -2
				weaponHandY = 12
				weaponHandAngle = 265
				break
			}
			case 1: {
				weaponHandX = 3
				weaponHandY = 13
				weaponHandAngle = 270
				break
			}
			case 2: {
				weaponHandX = 7
				weaponHandY = 13
				weaponHandAngle = 275
				break
			}
			case 3: {
				weaponHandX = 8
				weaponHandY = 14
				weaponHandAngle = 275
				break
			}
			case 4: {
				weaponHandX = 2
				weaponHandY = 12
				weaponHandAngle = 275
				break
			}
			case 5: {
				weaponHandX = -2
				weaponHandY = 13
				weaponHandAngle = 270
				break
			}
			case 6: {
				weaponHandX = -4
				weaponHandY = 15
				weaponHandAngle = 265
				break
			}
			case 7: {
				weaponHandX = -5
				weaponHandY = 14
				weaponHandAngle = 265
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanRoll): {
		switch (image_index) {
			case 0: {
				weaponHandX = -3
				weaponHandY = 12
				weaponHandAngle = 265
				break
			}
			case 1: {
				weaponHandX = 9
				weaponHandY = 14
				weaponHandAngle = 335
				break
			}
			case 2: {
				weaponHandX = 5
				weaponHandY = 2
				weaponHandAngle = 270
				break
			}
			case 3: {
				weaponHandX = -6
				weaponHandY = 0
				weaponHandAngle = 90
				break
			}
			case 4: {
				weaponHandX = -19
				weaponHandY = 3
				weaponHandAngle = 340
				break
			}
			case 5: {
				weaponHandX = -15
				weaponHandY = 11
				weaponHandAngle = 265
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanAirSpin): {
		switch (image_index) {
			case 0: {
				weaponHandX = -3
				weaponHandY = 12
				weaponHandAngle = 265
				break
			}
			case 1: {
				weaponHandX = 9
				weaponHandY = 14
				weaponHandAngle = 335
				break
			}
			case 2: {
				weaponHandX = 6
				weaponHandY = 9
				weaponHandAngle = 200
				break
			}
			case 3: {
				weaponHandX = -2
				weaponHandY = 5
				weaponHandAngle = 100
				break
			}
			case 4: {
				weaponHandX = -10
				weaponHandY = 11
				weaponHandAngle = 350
				break
			}
			case 5: {
				weaponHandX = -12
				weaponHandY = 12
				weaponHandAngle = 275
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanJump): {
		switch (image_index) {
			case 0: {
				weaponHandX = -6
				weaponHandY = 14
				weaponHandAngle = 265
				break
			}
			case 1: {
				weaponHandX = -10
				weaponHandY = 19
				weaponHandAngle = 270
				break
			}
			case 2: {
				weaponHandX = -8
				weaponHandY = 19
				weaponHandAngle = 275
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanLand): {
		switch (image_index) {
			case 0: {
				weaponHandX = -4
				weaponHandY = 10
				weaponHandAngle = 270
				break
			}
			case 1: case 2: {
				weaponHandX = -6
				weaponHandY = 7
				weaponHandAngle = 270
				break
			}
			case 3: case 4: {
				weaponHandX = -6
				weaponHandY = 9
				weaponHandAngle = 270
				break
			}
			case 5: {
				weaponHandX = -4
				weaponHandY = 11
				weaponHandAngle = 270
				break
			}
			case 6: {
				weaponHandX = -4
				weaponHandY = 12
				weaponHandAngle = 270
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanWallSlide): {
		weaponHandX = 4
		weaponHandY = 27
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanLedgeWeaponInHands): {
		weaponHandX = 0
		weaponHandY = 19
		weaponHandAngle = 270
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanClimbPreWeaponInHands): {
		weaponHandX = 0
		weaponHandY = 19
		weaponHandAngle = 270
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanClimb): {
		switch (image_index) {
			case 0: {
				weaponHandX = -2
				weaponHandY = 7
				weaponHandAngle = 270
				break
			}
			case 1: {
				weaponHandX = -9
				weaponHandY = 6
				weaponHandAngle = 270
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanSit): {
		switch (image_index) {
			case 0: {
				weaponHandX = -4
				weaponHandY = 10
				weaponHandAngle = 270
				break
			}
			case 1: {
				weaponHandX = -6
				weaponHandY = 7
				weaponHandAngle = 270
				break
			}
			case 2: {
				weaponHandX = -6
				weaponHandY = 3
				weaponHandAngle = 270
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanAttack1_1): {
			switch (image_index) {
				case (0): {
					weaponHandX = -13
					weaponHandY = 20
					weaponHandAngle = 100
					break
				}
				case (1): {
					weaponHandX = -4
					weaponHandY = 30
					weaponHandAngle = 50
					break
				}
				case (2): {
					weaponHandX = 10
					weaponHandY = 29
					break
				}
				case (3): {
					weaponHandX = 18
					weaponHandY = 8
					weaponHandAngle = 270
					break
				}
				case (4): {
					weaponHandX = 14
					weaponHandY = 6
					weaponHandAngle = 270
					break
				}
				case (5): {
					weaponHandX = 3
					weaponHandY = 10
					weaponHandAngle = 270
					break
				}
			} break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		case (SprHumanAttack2_1): {
			switch (image_index) {
				case (0): {
					weaponHandX = -5
					weaponHandY = 21
					break
				}
				case (1): {
					weaponHandX = 21
					weaponHandY = 16
					weaponHandAngle = 270
					break
				}
				case (2): case (3): {
					weaponHandX = -3
					weaponHandY = 22
					weaponHandAngle = 315
					break
				}
			} break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		case (SprHumanAttack2_2): {
			switch (image_index) {
				case (2): case (3): {
					weaponHandX = -5
					weaponHandY = 21
					break
				}
				case (1): {
					weaponHandX = 21
					weaponHandY = 16
					weaponHandAngle = 270
					break
				}
				case (0): {
					weaponHandX = -3
					weaponHandY = 22
					weaponHandAngle = 315
					break
				}
			} break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		case (SprHumanAttack3): {
			switch (image_index) {
				case (0): {
					weaponHandX = -7
					weaponHandY = 10
					weaponHandAngle = 270
					break
				}
				case (1): {
					weaponHandX = 28
					weaponHandY = 15
					weaponHandAngle = 270
					break
				}
				case (2): {
					weaponHandX = 14
					weaponHandY = 13
					weaponHandAngle = 270
					break
				}
			} break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		case (SprHumanBlockPre): {
			weaponHandX = -3
			weaponHandY = 16
			weaponHandAngle = 270
			break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
		case (SprHumanBlock): {
			weaponHandX = -3
			weaponHandY = 20
			weaponHandAngle = 270
			break
		}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanBlockDeflect): {
		weaponHandX = -5
		weaponHandY = 20
		weaponHandAngle = 270
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanUseItem): 
	case (SprHumanUseGlasses): {
		weaponHandX = -4
		weaponHandY = 12
		weaponHandAngle = 270
		break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanChangeWeapon): {
		switch (image_index) {
			case (0): {
				weaponHandX = 0
				weaponHandY = 17
				weaponHandAngle = 333
				break
			}
			case (1): {
				weaponHandX = -4
				weaponHandY = 20
				weaponHandAngle = 30
				break
			}
			case (2): {
				weaponHandX = -4
				weaponHandY = 21
				weaponHandAngle = 200
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanGrabItem): {
		switch (image_index) {
			case 0: {
				weaponHandX = -3
				weaponHandY = 10
				weaponHandAngle = 270
				break
			}
			case 1: case 4: {
				weaponHandX = -4
				weaponHandY = 9
				weaponHandAngle = 265
				break
			}
			case 2: case 3: {
				weaponHandX = -4
				weaponHandY = 7
				weaponHandAngle = 265
				break
			}
			case 5: {
				weaponHandX = -4
				weaponHandY = 11
				weaponHandAngle = 270
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanDeath): {
		weaponHandAngle = 270
		
		switch (image_index) {
			case 0: {
				weaponHandX = -5
				weaponHandY = 9
				break
			}
			case 1: {
				weaponHandX = -2
				weaponHandY = 6
				break
			}
			
			case 2: {
				weaponHandX = -2
				weaponHandY = 4
				break
			}
			case 3: {
				weaponHandX = -2
				weaponHandY = 1
				break
			}
			case 4: {
				weaponHandX = -2
				weaponHandY = 1
				break
			}
			case 5: {
				weaponHandX = -2
				weaponHandY = 1
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	case (SprHumanDeathFall): {
		weaponHandAngle = 270
		
		switch (image_index) {
			case 0: {
				weaponHandX = -6
				weaponHandY = 7
				break
			}
			case 1: {
				weaponHandX = -6
				weaponHandY = 5
				break
			}
			case 2: {
				weaponHandWillDraw = false
				break
			}
		} break
	}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
	default: { weaponHandWillDraw = false }
}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

// Braço à frente do corpo
var limbSprite = noone
switch (sprite_index) {
	case (SprHumanIdle):                    { limbSprite = SprHumanIdleFront                     break }
	case (SprHumanWalk):                    { limbSprite = SprHumanWalkFront                     break }
	case (SprHumanRoll):                    { limbSprite = SprHumanRollFront                     break }
	case (SprHumanAirSpin):                 { limbSprite = SprHumanAirSpinFront                  break }
	case (SprHumanLedge):                   { limbSprite = SprHumanLedgeFront                    break }
	case (SprHumanClimbPre):                { limbSprite = SprHumanClimbPreFront                 break }
	case (SprHumanClimb):                   { limbSprite = SprHumanClimbFront                    break }
	case (SprHumanJump):                    { limbSprite = SprHumanJumpFront                     break }
	case (SprHumanLand):                    { limbSprite = SprHumanLandFront                     break }
	case (SprHumanWallSlide):               { limbSprite = SprHumanWallSlideFront                break }
	case (SprHumanSit):                     { limbSprite = SprHumanSitFront                      break }
	case (SprHumanUseItem):                 { limbSprite = SprHumanUseItemFront                  break }
	case (SprHumanUseGlasses):              { limbSprite = SprHumanUseGlassesFront               break }
	case (SprHumanChangeWeapon):            { limbSprite = SprHumanChangeWeaponFront             break }
	case (SprHumanGrabItem):                { limbSprite = SprHumanGrabItemFront                 break }
	case (SprHumanDeath):						 { limbSprite = SprHumanDeathFront                 break }
	case (SprHumanDeathFall):				    { limbSprite = SprHumanDeathFallFront                 break }
	
	case (SprHumanClimbPreWeaponInHands):   { limbSprite = SprHumanClimbPreWeaponInHandsFront    break }
	case (SprHumanLedgeWeaponInHands):      { limbSprite = SprHumanLedgeWeaponInHandsFront       break }
	case (SprHumanRunWeaponInHands):        { limbSprite = SprHumanRunWeaponInHandsFront         break }
	
	case (SprHumanPunch1_2):                { limbSprite = SprHumanPunch1_2Front                 break }
	case (SprHumanAttack1_1):               { limbSprite = SprHumanAttack1_1Front                break }
	case (SprHumanAttack2_1):               { limbSprite = SprHumanAttack2_1Front                break }
	case (SprHumanAttack2_2):               { limbSprite = SprHumanAttack2_2Front                break }
	case (SprHumanAttack3):                 { limbSprite = SprHumanAttack3Front                  break }
	case (SprHumanBlockPre):                { limbSprite = SprHumanBlockPreFront                 break }
	case (SprHumanBlock):                   { limbSprite = SprHumanBlockFront                    break }
	case (SprHumanBlockDeflect):            { limbSprite = SprHumanBlockDeflectFront             break }
}


////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

// Mudar posição do corpo
var bodyX = 0
var bodyY = 0
switch (sprite_index) {
	case (SprHumanPunch1_2): {
		switch (image_index) {
			case (3): case (4): case (5): case (6):{
				bodyX = 12
				break
			}
		} break
	}
}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

// Arma nas costas
var weaponSpriteBack = (((weapon[1] != noone) and (variable_struct_exists(global.weaponsArray[weapon[1]], "weaponSprite"))) ? (global.weaponsArray[weapon[1]].weaponSprite) : (noone))
if (weaponBackWillDraw and weaponSpriteBack != noone) {
	draw_sprite_ext(weaponSpriteBack, 1, X + (weaponBackX * image_xscale), Y - weaponBackY, image_xscale, 1, weaponBackAngle * image_xscale, c_white, 1)
}



// Corpo
draw_sprite_ext(sprite_index, image_index, X + (bodyX * image_xscale), Y + bodyY, image_xscale, 1,0, cWhite, 1)

// Cabeça
if (maskWillDraw and !instance_exists(ObjMaskAferDeath)) {
	draw_sprite_ext(spriteMask, spriteMaskIndex, X + (maskX * image_xscale) + (bodyX * image_xscale), Y - maskY, image_xscale, 1, maskAngle * image_xscale, cWhite, 1)
}

// Arma na mão
var weaponSpriteHand = ((variable_struct_exists(global.weaponsArray[weapon[0]], "weaponSprite")) ? (global.weaponsArray[weapon[0]].weaponSprite) : (noone))
if (weaponHandWillDraw and weaponSpriteHand) {
	draw_sprite_ext(weaponSpriteHand, 1, X + (weaponHandX * image_xscale) + (bodyX * image_xscale), Y + ((-weaponHandY) * image_xscale * image_xscale), image_xscale, 1, weaponHandAngle * image_xscale, c_white, 1)
}

// Braço à frente do corpo
if (limbSprite != noone) {
	draw_sprite_ext(limbSprite, image_index, X + (bodyX * image_xscale), Y, image_xscale, 1,0, cWhite, 1)
}