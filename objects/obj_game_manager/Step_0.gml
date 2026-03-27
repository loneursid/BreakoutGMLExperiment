// obj_game_manager — Step event

// Ignore input for the first few frames to absorb the window-focus click
if (input_delay > 0) {
    input_delay--;
    exit;
}

var _tap = device_mouse_check_button_pressed(0, mb_left);

switch (game_state) {

    case GameState.START:
        // Desktop: SPACE to start; Mobile: any tap
        if (keyboard_check_pressed(vk_space) || _tap) {
            _start_game();
        }
        break;

    case GameState.PLAYING:
        // Check win — all bricks destroyed
        if (instance_number(obj_brick) == 0) {
            audio_play(snd_win);
            game_state = GameState.WIN;
        }
        break;

    case GameState.GAME_OVER:
    case GameState.WIN:
        if (keyboard_check_pressed(ord("R")) || _tap) {
            _restart_game();
        }
        break;
}

/// @func _start_game()
/// Transitions from START to PLAYING — creates ball, paddle and bricks
function _start_game() {
    game_state = GameState.PLAYING;
    game_score = 0;

    // Create paddle
    paddle_id = instance_create_layer(CANVAS_W / 2, PADDLE_Y, "Instances", obj_paddle);

    // Create ball — centred, 10% above paddle, moving up-right at 45 degrees
    var _bx = CANVAS_W / 2;
    var _by = PADDLE_Y - (PADDLE_H / 2) - BALL_RADIUS - floor(CANVAS_H * 0.10);
    ball_id = instance_create_layer(_bx, _by, "Instances", obj_ball);

    // Create brick grid
    _create_bricks();
}

/// @func _create_bricks()
/// Programmatically places the 8×5 brick grid
function _create_bricks() {
    var _brick_w = floor(
        (CANVAS_W - 2 * BRICK_MARGIN_X - (BRICK_COLS - 1) * BRICK_GAP) / BRICK_COLS
    );
    var _colours = [
        COL_BRICK_RED,
        COL_BRICK_ORANGE,
        COL_BRICK_YELLOW,
        COL_BRICK_GREEN,
        COL_BRICK_BLUE
    ];

    for (var _row = 0; _row < BRICK_ROWS; _row++) {
        for (var _col = 0; _col < BRICK_COLS; _col++) {
            var _bx = BRICK_MARGIN_X + _col * (_brick_w + BRICK_GAP) + _brick_w / 2;
            var _by = BRICK_TOP_Y + _row * (BRICK_H + BRICK_GAP) + BRICK_H / 2;
            var _b  = instance_create_layer(_bx, _by, "Instances", obj_brick);
            _b.brick_colour = _colours[_row];
            _b.brick_w      = _brick_w;
            _b.brick_h      = BRICK_H;
        }
    }
}

/// @func _restart_game()
/// Cleans up all instances and returns to START
function _restart_game() {
    with (obj_brick)  instance_destroy();
    with (obj_ball)   instance_destroy();
    with (obj_paddle) instance_destroy();
    game_score = 0;
    ball_id    = noone;
    paddle_id  = noone;
    game_state = GameState.START;
}
