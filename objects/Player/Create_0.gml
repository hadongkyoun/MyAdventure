

function set_animation(state)
{
	if(current_state == state)
		return;
		
	new_animation = variable_struct_get(animations, state);
	animation_frames = new_animation.frames;
	current_state = state;
}


// 60FPS
if(game_get_speed(gamespeed_fps) != 60)
	game_set_speed(60, gamespeed_fps);
target_delta = 1 / game_get_speed(gamespeed_fps);
actual_delta = delta_time / 1000000;
delta_multiplier = actual_delta / target_delta;


right_key = vk_right;
up_key = vk_up;
left_key = vk_left;
down_key = vk_down;


normalMoveSpeed = 2;
diagonalMoveSpeed = normalMoveSpeed * 0.707;

current_state = "";
//image_index = 0;
//image_speed = false;

animations = {
	idling:	{ frames: [0,1]},
	idlingup:	{ frames: [6,7]},
	idlingleft:	{ frames: [12,13]},
	idlingright:{ frames: [18,19]},
	down:		{ frames: [2,5] },
	up:			{ frames: [8,11] },
	left:		{ frames: [14,17]},
	right:		{ frames: [20,23]},
}

set_animation("idling");