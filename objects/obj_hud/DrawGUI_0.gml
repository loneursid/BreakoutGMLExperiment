// obj_hud — Draw GUI event

// Ensure GUI coordinate space matches the virtual canvas every frame
display_set_gui_size(CANVAS_W, CANVAS_H);

// Score — visible during PLAYING, GAME_OVER, WIN
if (obj_game_manager.game_state != GameState.START) {
    draw_set_font(-1);
    draw_set_colour(COL_HUD);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_text(16, 16, "Score: " + string(obj_game_manager.game_score));
}

// Mute button — top-right corner
var _mute_label = audio_is_muted() ? "SND OFF" : "SND ON";
draw_set_font(-1);
draw_set_colour(COL_HUD);
draw_set_halign(fa_right);
draw_set_valign(fa_top);
draw_text(CANVAS_W - 8, 16, _mute_label);
draw_set_halign(fa_left);

// State overlays
switch (obj_game_manager.game_state) {

    case GameState.START:
        draw_centred_text("BREAKOUT", CANVAS_H * 0.38, 32, COL_HUD);
        draw_centred_text("Press SPACE / Tap to start", CANVAS_H * 0.50, 16, COL_HUD);
        break;

    case GameState.GAME_OVER:
        draw_overlay(0.55);
        draw_centred_text("GAME OVER", CANVAS_H * 0.44, 32, COL_HUD);
        draw_centred_text("Score: " + string(obj_game_manager.game_score), CANVAS_H * 0.52, 20, COL_HUD);
        draw_centred_text("Press R / Tap to restart", CANVAS_H * 0.60, 16, COL_HUD);
        break;

    case GameState.WIN:
        draw_overlay(0.55);
        draw_centred_text("YOU WIN!", CANVAS_H * 0.44, 32, COL_HUD);
        draw_centred_text("Score: " + string(obj_game_manager.game_score), CANVAS_H * 0.52, 20, COL_HUD);
        draw_centred_text("Press R / Tap to restart", CANVAS_H * 0.60, 16, COL_HUD);
        break;
}
