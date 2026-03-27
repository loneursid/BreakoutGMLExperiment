// scr_collision.gml
// Collision helper functions called by obj_ball's Step event

/// @func ball_vs_walls(ball)
/// Reflects ball off left, right, and top canvas edges
function ball_vs_walls(ball) {
    if (ball.x - BALL_RADIUS <= 0) {
        ball.x = BALL_RADIUS;
        ball.vel_x = abs(ball.vel_x);
        audio_play(snd_wall_hit);
    }
    if (ball.x + BALL_RADIUS >= CANVAS_W) {
        ball.x = CANVAS_W - BALL_RADIUS;
        ball.vel_x = -abs(ball.vel_x);
        audio_play(snd_wall_hit);
    }
    if (ball.y - BALL_RADIUS <= 0) {
        ball.y = BALL_RADIUS;
        ball.vel_y = abs(ball.vel_y);
        audio_play(snd_wall_hit);
    }
}

/// @func ball_vs_paddle(ball, paddle) -> bool
/// Returns true if collision occurred
function ball_vs_paddle(ball, paddle) {
    var _hw = PADDLE_W / 2;
    var _hh = PADDLE_H / 2;
    var _pl = paddle.x - _hw;
    var _pt = paddle.y - _hh;
    var _pr = paddle.x + _hw;
    var _pb = paddle.y + _hh;

    var _hit = rectangle_in_circle(_pl, _pt, _pr, _pb, ball.x, ball.y, BALL_RADIUS);
    if (_hit && ball.vel_y > 0) {
        ball.vel_y = -abs(ball.vel_y);
        // Adjust vel_x based on hit offset from paddle centre (-1..+1 range)
        var _offset = (ball.x - paddle.x) / _hw;
        ball.vel_x = _offset * abs(ball.vel_y);
        audio_play(snd_paddle_hit);
        return true;
    }
    return false;
}

/// @func ball_vs_bricks(ball) -> bool
/// Returns true if any brick was hit this frame
function ball_vs_bricks(ball) {
    var _hit = false;
    with (obj_brick) {
        var _hw = brick_w / 2;
        var _hh = brick_h / 2;
        var _bl = x - _hw;
        var _bt = y - _hh;
        var _br = x + _hw;
        var _bb = y + _hh;

        if (rectangle_in_circle(_bl, _bt, _br, _bb, ball.x, ball.y, BALL_RADIUS)) {
            // Determine which face was hit and reflect accordingly
            var _overlap_x = min(abs(ball.x - _bl), abs(ball.x - _br));
            var _overlap_y = min(abs(ball.y - _bt), abs(ball.y - _bb));
            if (_overlap_x < _overlap_y) {
                ball.vel_x = -ball.vel_x;
            } else {
                ball.vel_y = -ball.vel_y;
            }
            instance_destroy();
            _hit = true;
            break; // one brick per frame
        }
    }
    return _hit;
}
