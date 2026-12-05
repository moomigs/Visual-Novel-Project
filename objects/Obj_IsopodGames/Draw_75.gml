if fade_out2 == false {
	draw_set_colour( c_white );
	draw_set_alpha(1);
	draw_sprite_stretched_ext(sprite_index, 0, 0, 0, display_get_gui_width(), display_get_gui_height(), make_colour_rgb(floor(255*blend_val), floor(255*blend_val), floor(255*blend_val)), image_alpha);
} else {
	draw_set_colour( c_black );
	draw_set_alpha(image_alpha);
	draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
}
draw_set_alpha(1);
draw_set_colour(c_white);