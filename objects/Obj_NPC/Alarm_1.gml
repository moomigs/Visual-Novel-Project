if not freeze and not global.entity_pause {
	up = random(1)>0.5;
	down = random(1)>0.5;
	left = random(1)>0.5;
	right = random(1)>0.5;
}

alarm_set(2, random_range(50, 80));