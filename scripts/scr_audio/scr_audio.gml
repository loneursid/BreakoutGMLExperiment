// scr_audio.gml
// Audio helpers — all sound playback goes through audio_play()

// Initialise global mute state once at game start
global.audio_muted = false;

/// @func audio_is_muted()
function audio_is_muted() {
    return global.audio_muted;
}

/// @func audio_toggle_mute()
function audio_toggle_mute() {
    global.audio_muted = !global.audio_muted;
}

/// @func audio_play(snd)
function audio_play(snd) {
    if (!global.audio_muted) {
        audio_play_sound(snd, 0, false);
    }
}
