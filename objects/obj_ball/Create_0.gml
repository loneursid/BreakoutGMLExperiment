// obj_ball — Create event
// Ball starts moving up-right at 45 degrees
// Use vel_x/vel_y (not built-in hspeed/vspeed) to avoid GameMaker auto-movement
var _angle = 45;
vel_x =  BALL_SPEED * cos(degtorad(_angle));
vel_y = -BALL_SPEED * sin(degtorad(_angle));
