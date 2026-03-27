// obj_paddle — Step event
var _dt = min(delta_time / 1_000_000, 1/30); // cap at 33ms

// Input: keyboard or touch (left half = left, right half = right)
var _left  = keyboard_check(vk_left)  || keyboard_check(ord("A"))
          || (device_mouse_check_button(0, mb_left) && device_mouse_x(0) < CANVAS_W / 2);
var _right = keyboard_check(vk_right) || keyboard_check(ord("D"))
          || (device_mouse_check_button(0, mb_left) && device_mouse_x(0) >= CANVAS_W / 2);

if (_left)  x -= PADDLE_SPEED * _dt;
if (_right) x += PADDLE_SPEED * _dt;

// Clamp to canvas bounds (x is centre of paddle)
x = clamp(x, PADDLE_W / 2, CANVAS_W - PADDLE_W / 2);
