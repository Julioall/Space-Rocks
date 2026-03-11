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

global.wave = 1 + floor(global.score / 500);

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

global.current_zone_name = "Espaco Profundo";
global.current_zone_tier = 0;

if (instance_exists(obj_ship)) {
    var ship = instance_find(obj_ship, 0);
    var best_tier = -1;

    if (view_enabled && view_visible[0]) {
        var camera_id = view_camera[0];
        var camera_w = camera_get_view_width(camera_id);
        var camera_h = camera_get_view_height(camera_id);
        var target_view_x = clamp(ship.x - (camera_w * 0.5), 0, room_width - camera_w);
        var target_view_y = clamp(ship.y - (camera_h * 0.5), 0, room_height - camera_h);

        camera_set_view_pos(camera_id, target_view_x, target_view_y);
    }

    for (var i = 0; i < array_length(enemy_zones); i++) {
        var zone = enemy_zones[i];

        if (point_distance(ship.x, ship.y, zone.x, zone.y) <= zone.radius && zone.tier > best_tier) {
            best_tier = zone.tier;
            global.current_zone_name = zone.name;
            global.current_zone_tier = zone.tier;
        }
    }
}

if (instance_number(obj_meteor) < desired_meteor_count && global.meteor_spawn_timer <= 0) {
    spawn_meteor();
    global.meteor_spawn_timer = 20;
}

for (var i = 0; i < array_length(enemy_zones); i++) {
    if (zone_enemy_count(i) < enemy_zones[i].population_target && global.enemy_spawn_timer <= 0) {
        spawn_enemy(i);
        global.enemy_spawn_timer = 30;
        break;
    }
}
