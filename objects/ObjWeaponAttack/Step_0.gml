event_inherited();

var findAnimation = FindAnimation(instance.weapon, instance.attackSequence)
if ((findAnimation.frameHit.instant) or
	(!findAnimation.frameHit.instant and instance.image_index > findAnimation.frameHit.index)) {
		instance_destroy()
}
