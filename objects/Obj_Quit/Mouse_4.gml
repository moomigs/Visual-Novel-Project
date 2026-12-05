if not active { return; }

audio_play_sound(snd_click, 1, false);
if instance_exists(Obj_MainMenuButton) and Obj_MainMenuButton.menuVisible {
	exit;
}


game_end();