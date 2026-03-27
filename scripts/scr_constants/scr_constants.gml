// scr_constants.gml
// All game constants defined as macros — no magic numbers elsewhere

#macro CANVAS_W       480
#macro CANVAS_H       854

#macro PADDLE_W       floor(CANVAS_W * 0.22)
#macro PADDLE_H       floor(CANVAS_H * 0.018)
#macro PADDLE_Y       floor(CANVAS_H * 0.88)
#macro PADDLE_SPEED   floor(CANVAS_H * 0.55)   // pixels per second

#macro BALL_RADIUS    floor(CANVAS_W * 0.012)
#macro BALL_SPEED     floor(CANVAS_H * 0.28)   // pixels per second

#macro BRICK_ROWS     5
#macro BRICK_COLS     8
#macro BRICK_H        floor(CANVAS_H * 0.03)
#macro BRICK_GAP      4
#macro BRICK_MARGIN_X floor(CANVAS_W * 0.04)
#macro BRICK_TOP_Y    floor(CANVAS_H * 0.12)

#macro SCORE_POINTS   10
#macro MUTE_BTN_SIZE  44

// Colour palette
#macro COL_BALL         c_white
#macro COL_PADDLE       c_white
#macro COL_BRICK_RED    make_colour_rgb(232, 64,  64)
#macro COL_BRICK_ORANGE make_colour_rgb(232, 128, 64)
#macro COL_BRICK_YELLOW make_colour_rgb(232, 208, 64)
#macro COL_BRICK_GREEN  make_colour_rgb(64,  192, 64)
#macro COL_BRICK_BLUE   make_colour_rgb(64,  128, 232)
#macro COL_HUD          c_white
#macro COL_OVERLAY_BG   make_colour_rgb(0, 0, 0)

// Game states
enum GameState {
    START,
    PLAYING,
    GAME_OVER,
    WIN
}
