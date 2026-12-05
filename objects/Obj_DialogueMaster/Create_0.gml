lines = [];
current_line = -1;

scene = noone;
entity_waitingfor = noone;
entity_waitingfor_battle = noone;

dont_freeze = false;

variable_waitfor = noone;

name_scribble = scribble("");
display_scribble = scribble("");
typist = scribble_typist();
typist.in(.75, 1);
typist_finished = false;
text_scale = 1;

textbox_visible = false;
history = [];

auto_skip = -1;

frame_count = 0;
text_speed = 1;

active = false;
working = false;
paused = false;
skippingto = -1;
skip = false;

goingto = -1;
choice_case = -1;
choices = [];
choices_visible = false;

background = noone;
background_dissolving = 0;
background_dissolving_final = 0;

pan_to_x = noone;//camera_get_view_x(view_camera[0]);
pan_to_y = noone;//camera_get_view_y(view_camera[0]);

initial_viewport_subject = noone;

titles = {};
characters = {};
buttons = [];

padding = 20;
padding2 = 4;

fade = 0;
fade_goal = 0;
fade_per_frame = 0;

textbox_y = 0;

function next_line() {
	if string_length(display_scribble.get_text())>0 and typist.get_state() < 1 {
		skip = true;
		return;
	}
	working = false;
	current_line ++;
	if array_length(lines) <= current_line {
		show_debug_message("EOF");
		instance_destroy();
	} else {
		lines[current_line] = string_trim_start(lines[current_line]);
		lines[current_line] = string_replace_all(lines[current_line], chr(8216), "'");
		lines[current_line] = string_replace_all(lines[current_line], chr(8217), "'");
		lines[current_line] = string_replace_all(lines[current_line], chr(8220), chr(34));
		lines[current_line] = string_replace_all(lines[current_line], chr(8221), chr(34));
		show_debug_message(string(current_line) + " " + lines[current_line]);

		display_scribble = scribble("");
		name_scribble = scribble("");
		typist_finished = false;
		var arguments = string_split(lines[current_line], " ")
		var command = arguments[0]
		working = true;
		if lines[current_line] == "" {
			//blank line
			next_line();
		} else if command == "background" {
			var arg = arguments[1];
			var bg = asset_get_index(arg);
		
			var lay_id = layer_get_id("Background_Top") or layer_get_id("Background");
			layer_background_stretch(layer_background_get_id(lay_id), true);
			var back_top = layer_background_get_id(lay_id);
			layer_background_alpha(back_top, 1);
			layer_background_blend(back_top, c_white);
			layer_background_sprite(back_top, bg);
		
			next_line();
		} else if command == "dissolve" {
			var arg = arguments[1];
			var arg_time = real(arguments[2]);
			var bg = asset_get_index(arg);
			
			var lay_top = layer_get_id("Background");
			if (lay_top == -1) {
			    lay_top = layer_get_id("Background_Top");
			}
			var lay_bottom = layer_get_id("Background_Bottom");
			if not lay_bottom {
				lay_bottom = layer_create(200, "Background_Bottom");
				var _bg_element = layer_background_create(lay_bottom, noone);
			}
			
			var back_top = layer_background_get_id(lay_top);
			var back_bottom = layer_background_get_id(lay_bottom);
			
			layer_background_stretch(back_top, true);
			layer_background_stretch(back_bottom, true);
			
			if layer_background_get_sprite(back_top) != -1 {
				layer_background_blend(back_bottom, c_white);
				layer_background_sprite(back_bottom, layer_background_get_sprite(back_top));
			} else {
				layer_background_blend(back_bottom, c_black);
				layer_background_sprite(back_bottom, noone);
			}
			layer_background_alpha(back_bottom, 1);
			
			layer_background_alpha(back_top, 0);
			layer_background_blend(back_top, c_white);
			layer_background_sprite(back_top, bg);
			
			background_dissolving_final = arg_time*game_get_speed(gamespeed_fps);
			background_dissolving = 0;
			
			next_line();
		} else if command == "fade_out" {
			var seconds = real(arguments[1]);
			var frames = game_get_speed(gamespeed_fps) * seconds;
			fade_per_frame = 1 / frames;
			fade_goal = 1;
			
			next_line()
		} else if command == "fade_in" {
			var seconds = real(arguments[1]);
			var frames = game_get_speed(gamespeed_fps) * seconds;
			fade_per_frame = 1 / frames;
			fade_goal = 0;
			
			next_line()
		} else if command == "textbox" {
			var arg1 = bool(arguments[1]);
			textbox_visible = arg1;
			
			next_line();
		} else if command == "text_speed" {
			var arg1 = real(arguments[1]);
			text_speed = arg1;
			
			next_line();
		} else if command == "autoskip" {
			var arg1 = real(arguments[1]);
			auto_skip = arg1;
			
			next_line();
		} else if command == "name" {
			var arg1 = arguments[1];
			var name = string_copy(lines[current_line], string_length(command)+1+string_length(arg1)+2, 100);
			//var arg2 = arguments[2];
			if not variable_global_exists("names") {global.names = {};}
			global.names[$ arg1] = name;
			
			next_line();
		} else if command == "new_title" {
			var arg = arguments[1];
			var text = string_copy(lines[current_line], string_length(command)+1+string_length(arg)+2, 255);
			
			var new_title = instance_create_depth(0, 0, 1, Obj_TitleText);
			new_title.set_text(text);
			titles[$ arg] = new_title;
			
			next_line();
		} else if command == "title_setpos" {
			var arg = arguments[1];
			var pos_x = real(arguments[2]);
			var pos_y = real(arguments[3]);
			
			titles[$ arg].set_position(pos_x, pos_y);
			
			next_line();
		} else if command == "title_setscale" {
			var arg = arguments[1];
			var scale = real(arguments[2]);
			
			titles[$ arg].scale = scale;
			
			next_line();
		} else if command == "title_fadein" {
			var arg = arguments[1];
			var fade_time = real(arguments[2]);
			
			titles[$ arg].fade_time = fade_time;
			titles[$ arg].fade_in();
			
			next_line();
		} else if command == "title_fadeout" {
			var arg = arguments[1];
			var fade_time = real(arguments[2]);
			
			titles[$ arg].fade_time = fade_time;
			titles[$ arg].fade_out();
			
			next_line();
		} else if command == "play_sound" {
			var arg = arguments[1];
			var sound = asset_get_index(arg);
			if !audio_is_playing(sound) {
				var fade = 0;
				if array_length(arguments)>2 {
					fade = real(arguments[2]);
				}
				var gain = audio_sound_get_gain(sound);
				audio_sound_gain(sound, 0);
				audio_play_sound(sound, 1, false);
				audio_sound_gain(sound, gain, fade*1000);
			}
			next_line();
		} else if command == "loop_sound" {
			var arg = arguments[1];
			var sound = asset_get_index(arg);
			if audio_sound_get_gain(sound) < .01 {
				audio_sound_gain(sound, 1);
				audio_stop_sound(sound);
			}
			if !audio_is_playing(sound) {
				var fade = 0;
				if array_length(arguments)>2 {
					fade = real(arguments[2]);
				}
				var gain = audio_sound_get_gain(sound);
				audio_sound_gain(sound, 0);
				audio_play_sound(sound, 1, true);
				audio_sound_gain(sound, gain, fade*1000);
			}
			next_line();
		} else if command == "set_sound_loop" {
			var arg = arguments[1];
			var start = real(arguments[2]);
			var stop = real(arguments[3]);
			var sound = asset_get_index(arg);
			audio_sound_loop_start(sound, start);
			audio_sound_loop_end(sound, start);
			
			next_line();
		} else if command == "set_sound_volume" {
			var arg = arguments[1];
			var gain = real(arguments[2]);
			var sound = asset_get_index(arg);
			audio_sound_gain(sound, gain);
			next_line();
		} else if command == "set_sound_pitch" {
			var arg = arguments[1];
			var pitch = real(arguments[2]);
			var sound = asset_get_index(arg);
			audio_sound_pitch(sound, pitch);
			
			next_line();
		} else if command == "set_sound_time" {
			var arg = arguments[1];
			var start = real(arguments[2]);
			var sound = asset_get_index(arg);
			audio_sound_set_track_position(sound, start);
			
			next_line();
		} else if command == "stop_sound" {
			var arg = arguments[1];
			var sound = asset_get_index(arg);
			var fade = 0;
			if array_length(arguments) > 2 {
				fade = real(arguments[2]);
				audio_sound_gain(sound, 0, fade*1000);
			}
			if skippingto != -1 or goingto != -1 or fade == 0 {
				audio_stop_sound(sound);
			} else {
				sound_stop = sound;
				alarm_set(2, fade*game_get_speed(gamespeed_fps)+2)
			}
			
			next_line();
		} else if command == "new_character" {
			var arg = arguments[1];
			var new_character = instance_create_depth(display_get_gui_width()/2, display_get_gui_height()/2, -1, Obj_Character);
			characters[$ arg] = new_character;
			
			next_line();
		} else if command == "set_sprite" {
			var arg1 = arguments[1];
			var arg2 = arguments[2];
			var character = characters[$ arg1];
			character.sprite_index = asset_get_index(arg2);
			
			next_line();
		} else if command == "set_position" {
			var arg1 = arguments[1];
			var arg_x = real(arguments[2]);
			var arg_y = real(arguments[3]);
			
			var character = characters[$ arg1];
			character.x = display_get_gui_width()/2 + arg_x*display_get_gui_width()/2;
			character.y = display_get_gui_height()/2 - arg_y*display_get_gui_height()/2;
			character.slide_x = arg_x;
			character.slide_y = arg_y;
			
			next_line();
		} else if command == "ref_pose" {
			var arg1 = arguments[1]; //character name
			var arg2 = arguments[2]; //part
			var arg3 = real(arguments[3]); //ref number
			var arg4 = arguments[4]; //sprite name
			
			if not variable_global_exists("ref_pose") {
				global.ref_pose = {
					pose: {},
					eyebrows: {},
					eyes: {},
					mouth: {},
					extra: {}
				};
			}
			
			if !struct_exists(global.ref_pose[$ arg2], arg1) {
				global.ref_pose[$ arg2][$ arg1] = [noone];
			}
			global.ref_pose[$ arg2][$ arg1][arg3] = arg4;
			
			next_line();
		} else if command == "set_pose" {
			var arg1 = arguments[1]; //character name
			
			var pose = asset_get_index(global.ref_pose[$"pose"][$ arg1][real(arguments[2])]);
			var eyebrows = asset_get_index(global.ref_pose[$"eyebrows"][$ arg1][real(arguments[3])]);
			var eyes = asset_get_index(global.ref_pose[$"eyes"][$ arg1][real(arguments[4])]);
			var mouth = asset_get_index(global.ref_pose[$"mouth"][$ arg1][real(arguments[5])]);
			var extra = noone;
			if array_length(arguments) > 6 {
				extra = asset_get_index(global.ref_pose[$"extra"][$ arg1][real(arguments[6])]);
			}
			
			var character = characters[$ arg1];
			if pose { character.sprite_index = pose; }
			if eyebrows { character.eyebrows = eyebrows; }
			if eyes { character.eyes = eyes; }
			if mouth { character.mouth = mouth; }
			if extra { character.extra = extra; }
			
			next_line();
		} else if command == "set_alpha" {
			var arg1 = arguments[1];
			var arg_alpha = real(arguments[2]);
			var arg_time = 1;
			if array_length(arguments)>3 {
				arg_time = real(arguments[3]);
			}
			
			var character = characters[$ arg1];
			character.desired_alpha = arg_alpha;
			character.alpha_slide = arg_time;
			
			next_line();
		} else if command == "set_scale" {
			var arg1 = arguments[1];
			var arg_scale = real(arguments[2]);
			
			var character = characters[$ arg1];
			character.image_xscale = arg_scale;
			character.image_yscale = arg_scale;
			
			next_line();
		} else if command == "slide" {
			var arg1 = arguments[1];
			var arg_x = real(arguments[2]);
			var arg_y = real(arguments[3]);
			var character = characters[$ arg1];
			
			character.slide_x = arg_x;
			character.slide_y = arg_y;
			
			next_line();
		} else if command == "pause" {
			if skippingto != -1 or goingto != -1 {
				next_line();
			} else {
				if array_length(arguments)>1 and real(arguments[1]) != 0 {
					paused = true;
					alarm_set(0, real(arguments[1])*game_get_speed(gamespeed_fps));
				}
			}
		} else if command == "goto_room" {
			if skippingto == -1 and goingto == -1 {
				room_goto(asset_get_index(arguments[1]));
			}
			
			next_line();
		} else if command == "skipto" {
			if skippingto == -1 {
				var arg = arguments[1];
				skippingto = arg;
			}
			
			next_line();
		} else if command == "choice" {
			var text = string_copy(lines[current_line], string_length(command)+2, string_length(lines[current_line]));
			
			text = string_delete(text, 1, 1);
			text = string_delete(text, string_length(text), 1);
			
			global.dialogueSkipping = false
			
			choices = string_split(text, "] [");
			for (var i = 0; i < array_length(choices); i++) {
				var t = scribble(choices[i]);
				t.starting_format("font_dialogue", c_white);
				t.align(fa_center, fa_middle);
				choices[i] = t;
			}
			choices_visible = true;
			choice_case = -1;
			textbox_visible = false;
		} else if command == "case" {
			var arg1 = real(arguments[1]);
			var arg2 = arguments[2];
			if choice_case == arg1 {
				if goingto == -1 {
					var arg = arguments[1];
					goingto = arg2;
				}
			}
			next_line();
		} else if command == "iftrue" {
			var arg1 = arguments[1];
			var arg2 = arguments[2];
			if variable_global_exists(arg1) and variable_global_get(arg1) == true {
				if goingto == -1 {
					goingto = arg2;
				}
			}
			next_line();
		} else if command == "waitfor" {
			var arg1 = arguments[1];
			if skippingto == -1 and goingto == -1 {
				paused = true;
				variable_waitfor = arg1;
				alarm_set(6, 5);
			} else {
				next_line();
			}
		} else if command == "goto" {
			if goingto == -1 {
				var arg = arguments[1];
				goingto = arg;
			}
			
			next_line();
		} else if command == "node" {
			var arg = arguments[1];
			if arg == skippingto {
				skippingto = -1;
			}
			if arg == goingto {
				goingto = -1;
			}
			
			next_line();
		} else if command == "end" {
			if goingto == -1 {
				instance_destroy();
			} else {
				next_line();
			}
		} else if command == "#" or string_copy(command,0,1)=="#" {
			//nothing
			next_line();
		} else if command == "call" {
			//function
			var arg = arguments[1];
			variable_global_get(arg)();
			
			next_line();
		} else if command == "script" {
			//function
			var arg = arguments[1];
			script_execute(asset_get_index(arg));
			
			next_line();
		} else if command == "trigger" {
			var arg1 = real(arguments[1]);
			var arg2 = 1;
			if array_length(arguments) > 2 {
				arg2 = real(arguments[2]);
				if scene != noone {
					scene.alarm[arg1] = arg2;
				}
			} else {
				with scene {
					event_perform(ev_alarm, arg1);
				}
			}
			
			next_line();
		} else if command == "scene_pan" {
			var arg1 = real(arguments[1]);
			var arg2 = real(arguments[2]);
			var pan_speed = 1;
			if array_length(arguments)>3 {
				pan_speed = real(arguments[3]);
			}
			
			pan_to_x = arg1;
			pan_to_y = arg2;
			//finish
			
			next_line();
		} else if command == "viewport_reset" {
			camera_set_view_target(view_camera[0], initial_viewport_subject);
			
			next_line();
		} else if command == "player_disable" {
			var player = instance_find(Obj_Player, 0);
			if player != noone {
				player.input_enabled = false;
			}
			next_line();
		} else if command == "player_enable" {
			var player = instance_find(Obj_Player, 0);
			if player != noone {
				player.input_enabled = true;
			}
			next_line();
		} else if command == "entity_speed" {
			var arg1 = arguments[1];
			var arg2 = real(arguments[2]);
			var entity = variable_instance_get(scene, arg1);
			entity.move_speed = arg2;
			
			next_line();
		} else if command == "entity_walk_to" {
			var arg1 = arguments[1];
			var arg2 = real(arguments[2]);
			var arg3 = real(arguments[3]);
			var entity = variable_instance_get(scene, arg1);
			if skippingto == -1 and goingto == -1 {
				entity.move_to(arg2, arg3);
			} else {
				entity.x = arg2;
				entity.y = arg3;
			}
			
			next_line();
		} else if command == "entity_walk" {
			var arg1 = arguments[1];
			var arg2 = real(arguments[2]);
			var arg3 = real(arguments[3]);
			var entity = variable_instance_get(scene, arg1);
			if skippingto == -1 and goingto == -1 {
				entity.move_to_relative(arg2, arg3);
			} else {
				entity.x = entity.x+arg2;
				entity.y = entity.y+arg3;
			}
			
			next_line();
		} else if command == "entity_turn" {
			var arg1 = arguments[1];
			var arg2 = arguments[2];
			var entity = variable_instance_get(scene, arg1);
			entity.face_direction(arg2);
			
			next_line();
		} else if command == "entity_waitfor" {
			var arg1 = arguments[1];
			var entity = variable_instance_get(scene, arg1);
			if skippingto == -1 and goingto == -1 {
				if entity.moving_to {
					paused = true;
					entity_waitingfor = entity;
					alarm_set(4, 1);
				} else { next_line(); }
			} else {
				next_line();
			}
		} else if command == "entity_setsprite" {
			var arg1 = arguments[1];
			var arg2 = arguments[2];
			var arg3 = 1;
			if array_length(arguments) > 3 {
				arg3 = real(arguments[3]);
			}
			var entity = variable_instance_get(scene, arg1);
			var setsprite = asset_get_index(arg2);
			entity.scene_setsprite = setsprite;
			entity.sprite_index = setsprite;
			entity.image_xscale = arg3;
			
			next_line();
		} else if command == "entity_freesprite" {
			var arg1 = arguments[1];
			var entity = variable_instance_get(scene, arg1);
			entity.scene_setsprite = noone;
			
			next_line();
		} else if command == "entity_waitfor_battle" {
			var arg1 = arguments[1];
			var entity = variable_instance_get(scene, arg1);
			if skippingto == -1 and goingto == -1 {
				paused = true;
				global.dialogueSkipping = false;
				entity_waitingfor_battle = entity;
				alarm_set(5, 5);
			} else {
				next_line();
			}
		} else if command == "entity_stop" {
			var arg1 = arguments[1];
			var entity = variable_instance_get(scene, arg1);
			entity.stop();
			next_line();
		} else if command == "entity_pause" {
			pause();
			next_line();
		} else if command == "entity_unpause" {
			unpause();
			next_line();
		} else {
			working = false;
			if is_string(global.names[$ command]) or command == "say" {
				if skippingto == -1 and goingto == -1 {
					//only display these lines
					cmd_length = string_length(command)+1;
					var display_final = string_copy(lines[current_line], cmd_length+1, string_length(lines[current_line])-cmd_length);
					display_scribble = scribble(display_final);
					//display_scribble.allow_text_getter();
					if command == "say" {
						name_scribble = scribble("");
						array_push(history, display_scribble.get_text());
					} else {
						var display_name = global.names[$ command];
						name_scribble = scribble(display_name);
						array_push(history, name_scribble.get_text() + ": " + display_scribble.get_text());
					}
					textbox_visible = true;
				} else {
					next_line();	
				}
			} else {
				show_error(" \n\n!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n\tUnable to interpret... \n\t"+lines[current_line]+"\n!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!\n\n ", true);
			}
		}

	}
}

function input() {
	if active and !paused and !working {
		next_line();
	}
}

function set_scene(scene_instance) {
	scene = scene_instance;
}

function go() {
	initial_viewport_subject = camera_get_view_target(view_camera[0]);
	if not dont_freeze {
		global.entity_pause = true;
	}
	//alarm_set(1, 10);
	event_perform(ev_alarm, 1);
}

function pause() {
	global.entity_pause = true;
}

function unpause() {
	global.entity_pause = false;
}

if variable_global_exists("game_settings") {
	typist.in(text_speed * global.game_settings.sliders[$"Text speed"]*1.2+0.35, 1);
	text_scale = global.game_settings.sliders[$"Font size"]*0.5 + 0.5;
}
if not variable_global_exists("dialogue_init") {
	
}