if battle_state != "idle"
and battle_target != noone
and instance_exists(battle_target)
and battle_target.hp > 0 {
	//currently battling!
	
	lock_direction = true;
	if battle_target.x < x and (abs(battle_target.y-y) < abs(battle_target.x-x)) {
		face_direction("left");
	} else if battle_target.x > x and (abs(battle_target.y-y) < abs(battle_target.x-x)) {
		face_direction("right");
	} else if battle_target.y < y {
		face_direction("up");
	} else {
		face_direction("down");
	}
	
	if battle_state == "attack" {
		var dist = point_distance(x, y, battle_target.x, battle_target.y)
		if dist <= battle_attack_distance {
			//attack!!!!! or defend???
			if random(10) >= 8 {
				move_stop();
				battle_state_tick = 0;
				alarm_set(4, 1);
			} else if battle_preferred_attack != noone {
				var attack = instance_create_depth(x, y, depth, battle_preferred_attack);
				attack.mover = self;
				attack.set_direction(direction);
				attack_pending = attack;
				attack.charge();
				battle_charging = true;
				alarm_set(3, random_range(chargetime_min, chargetime_max));
			} else if battle_preferred_attack == noone {
				//move_stop();
				//battle_state_tick = 0;
				//alarm_set(4, attack_postcooldown);
				
				var random_attack = irandom_range(0, 2);
				//if (abs(battle_target.x - x) <= 12 or abs(battle_target.y - y) <= 12) {
				//	random_attack = irandom_range(0, 3);
				//}
				var attack = instance_create_depth(x, y, depth, array_get(battle_attacks, random_attack));
				attack.mover = self;
				attack.set_direction(direction);
				attack_pending = attack;
				attack.charge();
				battle_charging = true;
				alarm_set(3, 1+random(1)*attack.windup*game_get_speed(gamespeed_fps));
			}
		} else if battle_charging == false {
			move_to(battle_target.x, battle_target.y);
		}
		movespeed_alpha = 1;
	} else if battle_state == "retreat" {
		move_to_relative(x - battle_target.x, y - battle_target.y);
		defending = battle_defend and battle_will_defend and (point_distance(x, y, battle_target.x, battle_target.y) <= battle_attack_distance);
		if defending {
			if facing == "down" {
				sprite_index = spr_Player_forward_defending;
			} else if facing == "up" {
				sprite_index = spr_Player_backward_defending;
			} else if facing == "right" or facing == "left" {
				sprite_index = spr_Player_right_defending;
			}
			movespeed_alpha = 0.5;
		}
	}
	
	battle_state_tick ++;
}
if hp <= 0 {
	battle_target = noone;
	free = true;
} else {
	if battle_target != noone and not instance_exists(battle_target) {
		battle_target = noone;
		free = true;
	}
	if battle_target != noone and instance_exists(battle_target) and battle_target.hp <= 0 {
		battle_target = noone;
		free = true;
	}
	if instance_exists(leader) {
		var enemy = instance_nearest(leader.x, leader.y, Obj_Robot);
		if enemy != noone and enemy.battle_target == leader and battle_target == noone {
			start_battle(enemy);
			free = false;
		}
    }
}
if free and battle_target == noone {
	battle_state = "idle";
	lock_direction = false;
	movespeed_alpha = 1;
	defending = false;
}

heavy_cooldown = max(heavy_cooldown - 1, 0);