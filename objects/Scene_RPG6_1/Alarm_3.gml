instance_destroy(new_player);

with(Obj_Wall) {
	instance_destroy();
}

collins = instance_create_depth(648, 360, 0, Obj_Entity_Collins);
gordon = instance_create_depth(288, 312, 0, Obj_Entity_Gordon);
phoebe = instance_create_depth(288, 384, 0, Obj_Entity_Phoebe);
rey = instance_create_depth(240, 336, 0, Obj_Entity_Rey);
mayor = instance_create_depth(648, 168, 0, Obj_NPC);

richard.x = 720;
richard.y = 360;

fade_effect.fade_in(1);