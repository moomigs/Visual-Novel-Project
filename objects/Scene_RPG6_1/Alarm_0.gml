if robots > 0 {
	robots --;
	richard.leader = new_player;
	var spawner = instance_find(Spawn_Robot, random_range(0, 8));
	var robot = spawner.spawn_robot()
	robot.start_battle(new_player);
	robot.ignore_collision = true;
	with(robot){
		on_die = function() {
			var player = instance_find(Obj_Player, 0)
			if instance_exists(player) {
				player.hp = min(player.hp + (player.max_health / 7), player.max_health);
			}
		}
	}
	alarm_set(0, 60*seconds_per_robot);
}