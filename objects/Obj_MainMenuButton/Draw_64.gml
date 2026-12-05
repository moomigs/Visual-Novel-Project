

view_width = display_get_gui_width();
view_height = display_get_gui_height();
height = view_height * 0.67;
width = height * 1;

var _x = x;
var _y = y;


draw_set_alpha(1);
draw_set_color(make_colour_rgb(255,255,255));
draw_set_valign(fa_middle);
draw_set_halign(fa_center);
draw_set_font(font_menu);

_x = x/room_width * display_get_gui_width();
_y = y/room_height * display_get_gui_height();
var _image_xscale = display_get_gui_width()/room_width;
var _image_yscale = display_get_gui_height()/room_height;

if mouse_hovering {
	draw_sprite_ext(spr_mainmenubutton_hover, 0, _x, _y, _image_xscale, _image_yscale, image_angle, image_blend, image_alpha);
} else {
	draw_sprite_ext(sprite_index, 0, _x, _y, _image_xscale, _image_yscale, image_angle, image_blend, image_alpha);
}
draw_text_transformed(_x, _y + _image_yscale*sprite_get_height(sprite_index)/2, button_text, _image_xscale, _image_yscale, 0);
