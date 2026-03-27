// obj_brick — Draw event
// bbox is derived from x/y and sprite_width/sprite_height
var _hw = brick_w / 2;
var _hh = brick_h / 2;
draw_set_colour(brick_colour);
draw_rectangle(x - _hw, y - _hh, x + _hw, y + _hh, false);
