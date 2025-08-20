actual_delta = delta_time / 1000000;
delta_multiplier = actual_delta / target_delta;


// @ Player move decision
var xMove = keyboard_check(right_key) - keyboard_check(left_key);
var yMove = keyboard_check(down_key)  - keyboard_check(up_key);

var move_speed = normalMoveSpeed;

if(xMove != 0 and yMove != 0)
	move_speed = diagonalMoveSpeed;
else
	move_speed = normalMoveSpeed;

var xMove_amount = xMove * move_speed *delta_multiplier;
var yMove_amount = yMove * move_speed * delta_multiplier;



// @ Check destination have collision
if (xMove != 0 and place_meeting(x + xMove_amount, y, Object2) == false) {
	x += xMove_amount;
}
if (yMove != 0 and place_meeting(x, y + yMove_amount, Object2) == false) {
    y += yMove_amount;
}



if (xMove == -1) {
    set_animation("left");
}
else if (xMove == 1) {
    set_animation("right");
}
else if (yMove == -1) {
    set_animation("up");
}
else if (yMove == 1) {
    set_animation("down");
}
else {
    if (current_state = "left") {
        set_animation("idlingleft");
    }
    if (current_state = "right") {
        set_animation("idlingright");
    }
    if (current_state = "up") {
        set_animation("idlingup");
    }
    if (current_state = "down") {
        set_animation("idling");
    }
}