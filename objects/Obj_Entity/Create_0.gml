event_inherited();

velocity_x = 0;
velocity_y = 0;

movespeed_alpha = 1;
lock_direction = false;
ignore_collision = false;
follow = noone;

pause = false;
global_paused = false;

push_x = 0;
push_y = 0;
push_friction = 0.8;

scene_setsprite = noone;
moving_to = false
goto_x = 0;
goto_y = 0;

up = false;
down = false;
left = false;
right = false;

facing = "down";

walking = false;
attacking = false;
defending = false;
attack_cooldown = 0;
attack_pending = noone;

show_healthbar = 0;

footstep_interval = game_get_speed(gamespeed_fps)/4;
footstep = 1;

function update_depth() {
	depth = room_height - y;
}

function die() {
	audio_play_sound(snd_die, 1, false, 4, 0, 1.5);
	instance_destroy();
}

function damage(n, from=noone, heavy=false) {
	if from != noone and from.friendly == friendly { return; }
	if passive { return; }
	if hp == 0 { return; }
	audio_play_sound(snd_hurt, 1, false, 2.5, 0, 0.9 + random(1) * 0.2);
	if defending and heavy==false { return; }
	if defending and heavy { n *= 0.5; }
	if from.friendly and from.object_index != Obj_Player { n *= 0.33; }
	var _hp = hp;
	if variable_instance_exists(self, "unkillable") and unkillable {
		_hp = max(max_health * 0.25, _hp - n);
	} else {
		_hp = max(0, _hp - n);
	}
	show_healthbar = 2*game_get_speed(gamespeed_fps);
	instance_create_depth(x, y, depth, Effect_entity_hurt).go(self);
	if _hp == 0 {
		hp = 0;
		if can_die {
			on_die();
			die();
		} else {
			on_die();
			battle_target = noone;
			battle_state = "idle";
			move_stop();
		}
	} else {
		if _hp > hp { return; }
		hp = _hp;
	}
}

/// @function entity_move_and_collide(dx, dy, [num_iterations], [xoff], [yoff], [max_x_move], [max_y_move])
/// @desc Custom move_and_collide for Obj_Entity.
///       Ignores other entities that share the same "friendly" value and have can_move == true.
///       Always collides with non-entity Obj_Solid instances (walls, etc.).
///       Clamps sliding speed so diagonal movement does not accelerate along flat walls.
///       Also pops out of any entities it is currently stuck inside.
function entity_move_and_collide(_dx, _dy, _num_iterations = 4, _xoff = 0, _yoff = 0, _max_x_move = undefined, _max_y_move = undefined)
{
    // Prevent diagonal wall-slide speed boost
    if (is_undefined(_max_x_move)) _max_x_move = abs(_dx);
    if (is_undefined(_max_y_move)) _max_y_move = abs(_dy);

    var _colliders = [];
    var _me = id;
    var _my_friendly = variable_instance_exists(id, "friendly") ? friendly : false;

    with (Obj_Solid)
    {
        if (id == _me) continue;
		if (!visible) continue; // Ignore invisible instances

        var _should_collide = true;

        // Only consider ignoring if this solid is actually an entity
        if (object_index == Obj_Entity || object_is_ancestor(object_index, Obj_Entity))
        {
            if (variable_instance_exists(id, "can_move") && can_move &&
                variable_instance_exists(id, "friendly") && friendly == _my_friendly)
            {
                _should_collide = false;
            }
        }

        if (_should_collide)
        {
            array_push(_colliders, id);
        }
    }

    // ---------- Unstuck / pop-out ----------
    // If we are currently overlapping any collider we should hit, push ourselves out
    var _max_push = 20; // max pixels to try pushing
    var _push_step = 1;

    for (var i = 0; i < array_length(_colliders); i++)
    {
        var _other = _colliders[i];
        if (!instance_exists(_other)) continue;

        if (place_meeting(x, y, _other))
        {
            // Direction away from the other entity (or random if perfectly overlapping)
            var _dir = point_direction(_other.x, _other.y, x, y);
            if (_dir == 0 && abs(x - _other.x) < 1 && abs(y - _other.y) < 1)
            {
                _dir = irandom(359);
            }

            var _steps = 0;
            while (place_meeting(x, y, _other) && _steps < _max_push)
            {
                x += lengthdir_x(_push_step, _dir);
                y += lengthdir_y(_push_step, _dir);
                _steps++;
            }

            // Optional: if still stuck after max push, try a few cardinal directions
            if (place_meeting(x, y, _other))
            {
                var _dirs = [0, 90, 180, 270];
                for (var d = 0; d < 4 && place_meeting(x, y, _other); d++)
                {
                    var _try_dir = _dirs[d];
                    var _saved_x = x;
                    var _saved_y = y;
                    x += lengthdir_x(_max_push, _try_dir);
                    y += lengthdir_y(_max_push, _try_dir);
                    if (place_meeting(x, y, _other))
                    {
                        x = _saved_x;
                        y = _saved_y;
                    }
                }
            }
        }
    }
    // ---------- End unstuck ----------

    // Now do the normal movement
    return move_and_collide(_dx, _dy, _colliders, _num_iterations, _xoff, _yoff, _max_x_move, _max_y_move);
}

function move_to(_x, _y) {
	goto_x = _x;
	goto_y = _y;
	moving_to = true;
}
function move_to_relative(_x, _y) {
	goto_x = x+_x;
	goto_y = y+_y;
	moving_to = true;
}
function move_stop() {
	goto_x = x;
	goto_y = y;
	moving_to = false;
}

function stop() {
	move_stop();
	up = false;
	down = false;
	right = false;
	left = false;
	moving_to = false;
}

function face_direction(d) {
	if d == "up" then direction = 90 facing = d;
	if d == "down" then direction = 270 facing = d;
	if d == "right" then direction = 0 facing = d;
	if d == "left" then direction = 180 facing = d;
}
function face_entity(e) {
	if e.x < x and (abs(e.y-y) < abs(e.x-x)) {
		face_direction("left");
	} else if e.x > x and (abs(e.y-y) < abs(e.x-x)) {
		face_direction("right");
	} else if e.y < y {
		face_direction("up");
	} else {
		face_direction("down");
	}
}

function push(_x, _y) {
	if passive { return; }
	if freeze { return; }
	push_x += _x;
	push_y += _y;
}


on_move_end = function() {}
restart_room_on_die = false;
on_die = function() {
	movespeed_alpha = 1;
	if restart_room_on_die {
		var fade = instance_create_depth(0, 0, 0, Effect_transition_fade);
		fade.transition = function() {
			audio_stop_all();
			room_restart();
		}
		fade.start(1);
	}
}