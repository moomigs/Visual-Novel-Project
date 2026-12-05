fade_out = true;
menu_music = audio_play_sound(m_awakening_station, 10, true, 1);
audio_sound_gain(menu_music, 0, 0);
audio_sound_gain(menu_music, 1, 5000);


with (Obj_MainMenuButton) { active = true; }
with (Obj_Quit) { active = true; }
with (Obj_Start) { active = true; }