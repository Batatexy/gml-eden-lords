var width = bbox_right - bbox_left
var height = bbox_bottom - bbox_top
	
if (global.pause == 0) {
	if (flickering > 0) { flickerRadius = random_range(0, flickering) }
}

draw_set_alpha(alpha)
gpu_set_blendmode(bm_add)
draw_ellipse_color(
	x - width  - flickerRadius,
	y - height - flickerRadius,
	x + width  + flickerRadius,
	y + height + flickerRadius,
	color,
	c_black,
	0
)
gpu_set_blendmode(bm_normal)
draw_set_alpha(1)