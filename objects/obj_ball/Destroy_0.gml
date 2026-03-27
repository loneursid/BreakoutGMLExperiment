// obj_ball — Destroy event
// Play ball lost sound only when ball exits bottom (game over), not on restart
if (obj_game_manager.game_state == GameState.GAME_OVER) {
    audio_play(snd_ball_lost);
}
