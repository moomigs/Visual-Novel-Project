collins = instance_find(Obj_Entity_Collins, 0);
child = instance_find(Obj_Entity_Child, 0);
gordon = instance_find(Obj_Entity_Gordon, 0);
gordon.image_alpha = 0;

if not variable_global_exists("rpg1_fail_goto") {
	global.rpg1_fail_goto = -1;
}

audio_stop_all();

new_player = noone;

dialoguemaster = instance_create_depth(x, y, -2, Obj_DialogueMaster);
dialoguemaster.set_scene(self);
dialoguemaster.file_name = "rpg1.txt";
dialoguemaster.ended = function() {
	
};
if global.rpg1_fail_goto != -1 {
	dialoguemaster.goingto = global.rpg1_fail_goto;
	show_debug_message("going to");
	show_debug_message(dialoguemaster.goingto);
}
dialoguemaster.go();
dialoguemaster.unpause();
