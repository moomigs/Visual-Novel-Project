if robots > 0 {
	robots --;
	richard.leader = new_player;
	var spawner = instance_find(Spawn_Robot, random_range(0, 8));
	var robot = spawner.spawn_robot()
	robot.start_battle(new_player);
	robot.ignore_collision = true;
	alarm_set(1, 60*8);
}