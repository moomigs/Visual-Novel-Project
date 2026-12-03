new_player = instance_create_depth(collins.x, collins.y, collins.depth, Obj_Player);
collins.freeze = true;
collins.image_alpha = 0;
collins.x = -64;
collins.y = -64;

new_player.face_direction("right");
new_player.can_die = false
new_player.restart_room_on_die = true;

richard.max_health = 350;
richard.hp = 350;
richard.retreattime_max = 50;

richard.start_battle(new_player);

rpg_6_wall1.x = rpg_6_wall1x;
rpg_6_wall1.y = rpg_6_wall1y;