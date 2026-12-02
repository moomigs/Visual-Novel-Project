fight_robo1 = false;
fight_robo2 = false;
fight_robo3 = false;

player = instance_find(Obj_Player, 0);
gordon = instance_find(Obj_Entity_Gordon, 0);
phoebe = instance_find(Obj_Entity_Phoebe, 0);

gordon.direction = 90;
phoebe.direction = 90;

audio_play_sound(m_neural_net_nightmare, 1, true);