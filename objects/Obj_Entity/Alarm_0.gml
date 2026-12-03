if walking {
	var entity_pause = variable_global_exists("entity_pause");
	if !pause and ((entity_pause and !global.entity_pause) or !entity_pause) {
		footstep *= -1;
		
		var _cam = view_camera[0];
	    var _vx = camera_get_view_x(_cam)-24;
	    var _vy = camera_get_view_y(_cam)-24;
	    var _vw = camera_get_view_width(_cam)+48;
	    var _vh = camera_get_view_height(_cam)+48;
    
	    if point_in_rectangle(x, y, _vx, _vy, _vx + _vw, _vy + _vh) {
			if velocity_y != 0 {
				instance_create_depth(x + 4*footstep, y + 8, 1, Obj_Footstep);
				audio_play_sound(snd_footstep, 1, false);
			} else if velocity_x != 0 {
				instance_create_depth(x, y + 8 + 0.5*footstep, 1, Obj_Footstep);
				audio_play_sound(snd_footstep, 1, false);
			}
		}
	}
	alarm_set(0, footstep_interval/movespeed_alpha);
}