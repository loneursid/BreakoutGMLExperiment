// scr_draw.gml
// Shared drawing utilities

/// @func draw_centred_text(text, y, size, colour)
/// Draws horizontally centred text at the given y position
function draw_centred_text(text, _y, size, colour) {
    draw_set_font(-1);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_colour(colour);
    draw_text_transformed(CANVAS_W / 2, _y, text, size / 16, size / 16, 0);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

/// @func draw_overlay(alpha)
/// Draws a semi-transparent black overlay over the full canvas
function draw_overlay(alpha) {
    draw_set_alpha(alpha);
    draw_set_colour(COL_OVERLAY_BG);
    draw_rectangle(0, 0, CANVAS_W, CANVAS_H, false);
    draw_set_alpha(1);
}
