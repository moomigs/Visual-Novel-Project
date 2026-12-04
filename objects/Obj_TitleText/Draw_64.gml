
x = display_get_gui_width()/2 + title_x*display_get_gui_width()/2;
y = display_get_gui_height()/2 - title_y*display_get_gui_height()/2;

draw_set_alpha(alpha);
draw_set_colour(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

//draw_text_transformed(x, y, text, scale, scale, image_angle);

if text != noone {
	text.align(fa_center, fa_middle);
	text.scale(scale);
	text.blend(c_white, alpha);
	text.sdf_shadow(c_black, 0.85, 0, 2, 6);
	text.draw(x, y);
}