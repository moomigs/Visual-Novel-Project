if not active { return; }

if menuVisible {
	instance_destroy(Obj_SettingsMenu);
} else {
	menuVisible = true;
	instance_create_depth(0, 0, 0, Obj_SettingsMenu);
	audio_play_sound(snd_click, 1, false);
}