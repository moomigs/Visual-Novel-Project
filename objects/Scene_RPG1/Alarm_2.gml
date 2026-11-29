var fade = instance_create_depth(0, 0, 0, Effect_transition_fade);
fade.transition = function(){
	instance_destroy(new_player);
	
	collins.freeze = false;
	collins.image_alpha = 1;

	collins.x = 256;
	collins.y = 352;
	collins.direction = 0;

	child.x = 416;
	child.y = 352;
	
	camera_set_view_pos(view_camera[0], 0, 150);
	
	gordon.x = 672;
	gordon.y = 288;
	gordon.image_alpha = 1;
	gordon.ignore_collision = true;
	gordon.can_die = false;
	gordon.max_health = 250;
	gordon.hp = 250;
}
if dialoguemaster.goingto != -1 {
	fade.transition();
	return;
} else {
	fade.start(1);
}