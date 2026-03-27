// obj_hud — Step event
// Handle mute toggle: M key or tap on mute button (top-right)
var _mute_btn_x = CANVAS_W - MUTE_BTN_SIZE;
var _mute_btn_y = 0;

var _key_m = keyboard_check_pressed(ord("M"));
var _tap    = device_mouse_check_button_pressed(0, mb_left);
var _tap_x  = device_mouse_x(0);
var _tap_y  = device_mouse_y(0);
var _on_btn = (_tap_x >= _mute_btn_x && _tap_x <= CANVAS_W
            && _tap_y >= _mute_btn_y && _tap_y <= MUTE_BTN_SIZE);

if (_key_m || (_tap && _on_btn)) {
    audio_toggle_mute();
}
