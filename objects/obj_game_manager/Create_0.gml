// obj_game_manager — Create event
game_state = GameState.START;
game_score = 0;

// Fix GUI coordinate space to match virtual canvas
display_set_gui_size(CANVAS_W, CANVAS_H);

// Absorb the click that focused the window — ignore input for the first few frames
input_delay = 4;

// Instance references (set when PLAYING starts)
ball_id   = noone;
paddle_id = noone;

// Create HUD
hud_id = instance_create_layer(0, 0, "Instances", obj_hud);
