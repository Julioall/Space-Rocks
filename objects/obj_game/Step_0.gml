if (global.game_over) {
    if (!global.game_over_cleanup_done) {
        with (obj_enemy) instance_destroy();
        with (obj_enemy_bullet) instance_destroy();
        with (obj_bullet) instance_destroy();
        global.game_over_cleanup_done = true;
    }

    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("R")) || mouse_check_button_pressed(mb_left)) {
        room_restart();
    }

    exit;
}

global.wave = 1 + floor(global.score / 400);

var meteor_target = clamp(4 + floor((global.wave - 1) * 0.5), 4, 8);
var enemy_target = clamp(1 + floor((global.wave - 1) * 0.5), 1, 3);

if (global.meteor_spawn_timer > 0) {
    global.meteor_spawn_timer--;
}
if (global.enemy_spawn_timer > 0) {
    global.enemy_spawn_timer--;
}
if (global.respawn_timer > 0) {
    global.respawn_timer--;
}

if (!instance_exists(obj_ship) && global.lives > 0 && global.respawn_timer <= 0) {
    spawn_player();
}

if (instance_number(obj_meteor) < meteor_target && global.meteor_spawn_timer <= 0) {
    spawn_meteor();
    global.meteor_spawn_timer = 45;
}

if (instance_number(obj_enemy) < enemy_target && global.enemy_spawn_timer <= 0) {
    spawn_enemy();
    global.enemy_spawn_timer = max(90, 240 - ((global.wave - 1) * 20));
}
