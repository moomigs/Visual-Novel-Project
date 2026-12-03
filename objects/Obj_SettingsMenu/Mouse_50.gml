var cl = camera_get_view_x(view_camera[0])
var ct = camera_get_view_y(view_camera[0])
var off_x = mouse_x - cl
var off_y = mouse_y - ct
var off_x_percent = off_x / camera_get_view_width(view_camera[0])
var off_y_percent = off_y / camera_get_view_height(view_camera[0])
mousex = off_x_percent * display_get_gui_width()
mousey = off_y_percent * display_get_gui_height()

var _keys = struct_get_names(global.game_settings.sliders);
for (var i = 0; i < array_length(_keys); i++) {
	var _name = _keys[i];
	var _value = global.game_settings.sliders[$ _name];
	
	var slider_size = 2*width/3 - padding*4;
	var _x = view_width/2 - width/3
	var _y = view_height/2 - height/2 + padding + i*padding*5;
	var x1, y1, x2, y2;
	x1 = _x-slider_size/2;
	y1 = _y+padding*3-padding/2-3;
	x2 = _x+slider_size/2;
	y2 = _y+padding*3+padding/2+3;
	x_extra = padding*0.66;
	if mousex > (x1-x_extra) and mousex < (x2+x_extra) and mousey > y1 and mousey < y2 {
		var nvalue = clamp((mousex - x1) / (x2 - x1), 0, 1);
		global.game_settings.sliders[$ _name] = nvalue;
	}
}