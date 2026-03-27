// obj_ball — Step event
var _dt = min(delta_time / 1000000, 1/30); // cap at 33ms to prevent teleporting on lag spikes

// Move
x += vel_x * _dt;
y += vel_y * _dt;

// Wall collisions
ball_vs_walls(id);

// Paddle collision
var _paddle = instance_find(obj_paddle, 0);
if (instance_exists(_paddle)) {
    ball_vs_paddle(id, _paddle);
}

// Brick collisions
ball_vs_bricks(id);

// Ball lost — passed the bottom edge
if (y - BALL_RADIUS > CANVAS_H) {
    // Signal game manager then destroy self
    obj_game_manager.game_state = GameState.GAME_OVER;
    instance_destroy();
}
