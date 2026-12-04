
global.default_width = 1280;
global.default_height = 720;

//display_set_gui_size(global.default_width, global.default_height);

global.game_settings = {
	sliders: {
		"Text speed": 0.5,
		"Font size": 1,
		"Volume": 0.5
	},
	booleans: {
		"Fullscreen": true
	}
};

audio_master_gain(global.game_settings.sliders[$"Volume"]);
//window_set_fullscreen(true);
display_set_gui_size(display_get_width(), display_get_height());