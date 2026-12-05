if not active { return; }

if !instance_exists(Obj_SettingsMenu) {
	audio_play_sound(snd_hover, 1, false);
	mouse_hovering = true;
}