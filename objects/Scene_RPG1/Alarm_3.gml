new_player = instance_create_depth(collins.x, collins.y, collins.depth, Obj_Player);
collins.freeze = true;
collins.image_alpha = 0;
collins.x = -64;
collins.y = -64;

new_player.can_die = true;
new_player.restart_room_on_die = true;

child.x = -64;
child.y = -64;
child.image_alpha = 0;

dialoguemaster.pan_to_x = noone;
dialoguemaster.pan_to_y = noone;
gordon.ignore_collision = false;
retreattime_max = 30;
gordon.start_battle(new_player);
global.rpg1_fail_goto = 2;