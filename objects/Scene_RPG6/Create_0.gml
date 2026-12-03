collins = instance_find(Obj_Entity_Collins, 0);
phoebe = instance_find(Obj_Entity_Phoebe, 0);
gordon = instance_find(Obj_Entity_Gordon, 0);
richard = instance_find(Obj_Entity_Richard, 0);

new_player = noone;
global.gem_power = false;

rpg_6_wall1x = 288;
rpg_6_wall1y = 168;
rpg_6_wall1.x = 0;
rpg_6_wall1.y = 0;

fade_effect = instance_create_depth(0, 0, 0, Effect_transition_fade);

dialoguemaster = instance_create_depth(x, y, -2, Obj_DialogueMaster);
dialoguemaster.set_scene(self);
dialoguemaster.file_name = "rpg6.txt";
dialoguemaster.ended = function() {
	
};
dialoguemaster.go();
dialoguemaster.unpause();