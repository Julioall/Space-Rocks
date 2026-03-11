draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_white);

var view_x = 0;
var view_y = 0;
var view_w = room_width;
var view_h = room_height;

if (view_enabled && view_visible[0]) {
    view_x = camera_get_view_x(view_camera[0]);
    view_y = camera_get_view_y(view_camera[0]);
    view_w = camera_get_view_width(view_camera[0]);
    view_h = camera_get_view_height(view_camera[0]);
}

draw_text(view_x + 24, view_y + 24, "SCORE: " + string(global.score));
draw_text(view_x + 24, view_y + 52, "WAVE: " + string(global.wave));
draw_text(view_x + 24, view_y + 80, "VIDAS: " + string(max(global.lives, 0)));

var hp_text = "HP: --";
var weapon_text = "ARMA: --";
if (instance_exists(obj_ship)) {
    var ship = instance_find(obj_ship, 0);
    hp_text = "HP: " + string(max(ship.hp, 0)) + "/" + string(ship.max_hp);
    weapon_text = "ARMA: " + global.get_weapon(ship.current_weapon_id).label + " [Q/E ou 1-4]";
} else if (!global.game_over && global.lives > 0) {
    hp_text = "RESPAWN: " + string(max(1, ceil(global.respawn_timer / 60)));
}

draw_text(view_x + 24, view_y + 108, hp_text);
draw_text(view_x + 24, view_y + 136, "SETOR: " + global.current_zone_name);
draw_text(view_x + 24, view_y + 164, "AMEACA: " + string(global.current_zone_tier));
draw_text(view_x + 24, view_y + 192, weapon_text);

var map_w = 220;
var map_h = 220;
var map_pad = 24;
var map_x = view_x + view_w - map_w - map_pad;
var map_y = view_y + map_pad;
var map_r = map_w * 0.5;
var map_cx = map_x + map_r;
var map_cy = map_y + map_r;
var map_scale_x = map_w / room_width;
var map_scale_y = map_h / room_height;

minimap_x = map_x;
minimap_y = map_y;
minimap_scale_x = map_scale_x;
minimap_scale_y = map_scale_y;
minimap_cx = map_cx;
minimap_cy = map_cy;
minimap_r = map_r;

draw_set_alpha(0.75);
draw_set_colour(c_black);
draw_circle(map_cx, map_cy, map_r, false);

draw_set_alpha(1);
draw_set_colour(c_white);
draw_circle(map_cx, map_cy, map_r, true);
draw_text(map_cx - 22, map_y + 8, "MAPA");

for (var zone_index = 0; zone_index < array_length(enemy_zones); zone_index++) {
    var zone = enemy_zones[zone_index];
    var zone_x1 = map_x + ((zone.x - zone.radius) * map_scale_x);
    var zone_y1 = map_y + ((zone.y - zone.radius) * map_scale_y);
    var zone_x2 = map_x + ((zone.x + zone.radius) * map_scale_x);
    var zone_y2 = map_y + ((zone.y + zone.radius) * map_scale_y);
    var zone_col = c_yellow;

    switch (zone.tier) {
        case 1:
            zone_col = c_lime;
            break;
        case 2:
            zone_col = c_yellow;
            break;
        case 3:
            zone_col = c_orange;
            break;
        default:
            zone_col = c_red;
            break;
    }

    draw_set_alpha(0.08);
    draw_set_colour(zone_col);
    draw_ellipse(zone_x1, zone_y1, zone_x2, zone_y2, false);
    draw_set_alpha(0.35);
    draw_ellipse(zone_x1, zone_y1, zone_x2, zone_y2, true);
}

with (obj_meteor) {
    var px = other.minimap_x + (x * other.minimap_scale_x);
    var py = other.minimap_y + (y * other.minimap_scale_y);
    var dist_to_center = point_distance(px, py, other.minimap_cx, other.minimap_cy);

    if (dist_to_center <= other.minimap_r - 2) {
        draw_set_alpha(0.85);
        draw_set_colour(c_gray);
        draw_circle(px, py, 1, false);
    }
}

with (obj_enemy) {
    var px = other.minimap_x + (x * other.minimap_scale_x);
    var py = other.minimap_y + (y * other.minimap_scale_y);
    var dist_to_center = point_distance(px, py, other.minimap_cx, other.minimap_cy);
    var enemy_col = c_red;

    switch (zone_tier) {
        case 1:
            enemy_col = c_lime;
            break;
        case 2:
            enemy_col = c_yellow;
            break;
        case 3:
            enemy_col = c_orange;
            break;
        default:
            enemy_col = c_red;
            break;
    }

    if (dist_to_center <= other.minimap_r - 2) {
        draw_set_alpha(1);
        draw_set_colour(enemy_col);
        draw_circle(px, py, 2, false);
    }
}

if (instance_exists(obj_ship)) {
    var ship = instance_find(obj_ship, 0);
    var ship_px = map_x + (ship.x * map_scale_x);
    var ship_py = map_y + (ship.y * map_scale_y);

    draw_set_alpha(1);
    draw_set_colour(c_aqua);
    draw_circle(ship_px, ship_py, 2, false);
}

for (var mask_y = 0; mask_y < map_h; mask_y++) {
    var dy = abs(mask_y - map_r);

    if (dy >= map_r) {
        draw_set_alpha(1);
        draw_set_colour(c_black);
        draw_line(map_x, map_y + mask_y, map_x + map_w, map_y + mask_y);
        continue;
    }

    var inside_half = sqrt((map_r * map_r) - (dy * dy));
    var left_cut = map_cx - inside_half;
    var right_cut = map_cx + inside_half;

    draw_set_alpha(1);
    draw_set_colour(c_black);
    draw_line(map_x, map_y + mask_y, left_cut, map_y + mask_y);
    draw_line(right_cut, map_y + mask_y, map_x + map_w, map_y + mask_y);
}

draw_set_colour(c_white);
draw_circle(map_cx, map_cy, map_r, true);

draw_set_alpha(1);
draw_set_colour(c_white);

if (global.game_over) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(view_x + (view_w * 0.5), view_y + (view_h * 0.45), "GAME OVER");
    draw_text(view_x + (view_w * 0.5), view_y + (view_h * 0.52), "Pontuacao: " + string(global.score));
    draw_text(view_x + (view_w * 0.5), view_y + (view_h * 0.59), "Pressione ENTER, R ou clique para reiniciar");
}
