//text
//alpha
//fade_time

fade = 0;

title_x = x;
title_y = y;

function set_position(_x, _y) {
	title_x = _x;
	title_y = _y;
}
function set_text(_text) {
	text = scribble(_text);
	text.starting_format("font_dialogue", c_white);
}

function fade_in() {
	fade = 1;
}
function fade_out() {
	fade = -1;
	alarm_set(0, fade_time*game_get_speed(gamespeed_fps) +1);
}