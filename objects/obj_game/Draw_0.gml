draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);

draw_text(24, 24, "SCORE: " + string(global.score));
draw_text(24, 52, "WAVE: " + string(global.wave));
draw_text(24, 80, "VIDAS: " + string(max(global.lives, 0)));

var hp_text = "HP: --";
if (instance_exists(obj_ship)) {
    var ship = instance_find(obj_ship, 0);
    hp_text = "HP: " + string(max(ship.hp, 0)) + "/" + string(ship.max_hp);
} else if (!global.game_over && global.lives > 0) {
    hp_text = "RESPAWN: " + string(max(1, ceil(global.respawn_timer / 60)));
}

draw_text(24, 108, hp_text);

if (global.game_over) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(room_width * 0.5, room_height * 0.45, "GAME OVER");
    draw_text(room_width * 0.5, room_height * 0.52, "Pontuacao: " + string(global.score));
    draw_text(room_width * 0.5, room_height * 0.59, "Pressione ENTER, R ou clique para reiniciar");
}
