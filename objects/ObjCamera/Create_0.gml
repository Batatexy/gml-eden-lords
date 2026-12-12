global.gameWidth  = 320;
global.gameHeight = 180;
camera_set_view_size(view_camera[0], global.gameWidth, global.gameHeight);
camera_set_view_pos(view_camera[0], x, y);

left = 0
top = 0
width = 0
height = 0

lock = false

followX = 0
followY = 0
hpDistance = 25
horizontalPosition = 0

verticalPosition = 1.5
verticalPositionFall = 0

horizontalOffset = 0
verticalOffset = 0

smoothnessX = 1
smoothnessY = 4
camTrailSpeed = 0.25

shakeAmount = 0
shakeTimerValue = 5
shakeTimer = shakeTimerValue

display_set_gui_size(global.gameWidth, global.gameHeight)

backgrounds = [ backgroundsEnum.FOREST1, backgroundsEnum.FOREST1 ]
alphaDefaultValue = 0.01
alphaValue = alphaDefaultValue
alpha = 0

parallaxDebug = false
backgroundsArray = [
	{
		name: "Forest1",
		layers: [
			{
				color: make_color_rgb(0, 150, 200),
				speedX: 0.00005,
				speedY: 0.00005,
				distance: [0, -200],
			},
			{
				sprite: BgCloud1,
				speedX: 0.0001,
				speedY: 0.0001,
				distance: [0, -270]
			},
			{
				sprite: BgMontains1,
				speedX: 0.025,
				speedY: 0.025,
				distance: [50, -35]
			},
			{
				sprite: BgMontains2,
				speedX: 0.05,
				speedY: 0.05,
				distance: [0, 50]
			},
			{
				sprite: BgForest1,
				speedX: 0.25,
				speedY: 0.25,
				distance: [0, 420]
			},
			{
				sprite: BgTrees2,
				speedX: 0.5,
				speedY: 0.5,
				distance: [0, 900]
			}
		]
	},
	{
		name: "Cave1",
		layers: [
			{
				color: make_color_rgb(100, 100, 100),
				speedX: 0.1,
				speedY: 0.1,
				distance: [0, 0],
			},
			{
				sprite: BgWaterCave1,
				speedX: 0.25,
				speedY: 0.25,
				distance: [0, 550]
			},
			{
				sprite: BgWaterRocks1,
				speedX: 0.5,
				speedY: 0.5,
				distance: [850, 1230]
			}
		]
	},
]

window_set_fullscreen(!window_get_fullscreen())