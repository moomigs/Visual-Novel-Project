
view_width = display_get_gui_width();
view_height = display_get_gui_height();

var xscale = view_width / global.default_width;
var yscale = view_height / global.default_height;

draw_sprite_ext(sprite_index, 0, x, y, image_xscale*xscale, image_yscale*yscale, image_angle, image_blend, image_alpha);
if eyebrows != -1 {
	draw_sprite_ext(eyebrows, 0, x, y, image_xscale*xscale, image_yscale*yscale, image_angle, image_blend, image_alpha);	
}
if eyes != -1 {
	draw_sprite_ext(eyes, 0, x, y, image_xscale*xscale, image_yscale*yscale, image_angle, image_blend, image_alpha);	
}
if mouth != -1 {
	draw_sprite_ext(mouth, 0, x, y, image_xscale*xscale, image_yscale*yscale, image_angle, image_blend, image_alpha);	
}
if extra != -1 {
	draw_sprite_ext(extra, 0, x, y, image_xscale*xscale, image_yscale*yscale, image_angle, image_blend, image_alpha);	
}