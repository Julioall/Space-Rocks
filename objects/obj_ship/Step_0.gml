image_angle = point_direction(x, y, mouse_x, mouse_y) - 90;

var forward_dir = image_angle + 90;
var thrusting = keyboard_check(vk_up) || keyboard_check(ord("W")) || mouse_check_button(mb_right);
var braking = keyboard_check(vk_down) || keyboard_check(ord("S"));

if (thrusting) {
    motion_add(forward_dir, thrust_power);

    if (thruster_cooldown <= 0) {
        var fx = instance_create_layer(
            x + lengthdir_x(26, forward_dir + 180),
            y + lengthdir_y(26, forward_dir + 180),
            "Instances",
            obj_effect
        );
        fx.fire_angle = image_angle;
        thruster_cooldown = 2;
    }
}

if (braking) {
    motion_add(forward_dir, -brake_power);
}

hspeed *= drag;
vspeed *= drag;

var move_speed = point_distance(0, 0, hspeed, vspeed);
if (move_speed > max_speed) {
    var move_dir = point_direction(0, 0, hspeed, vspeed);
    hspeed = lengthdir_x(max_speed, move_dir);
    vspeed = lengthdir_y(max_speed, move_dir);
}

var world_margin = 40;

if (x < world_margin) {
    x = world_margin;
    if (hspeed < 0) hspeed = 0;
}
else if (x > room_width - world_margin) {
    x = room_width - world_margin;
    if (hspeed > 0) hspeed = 0;
}

if (y < world_margin) {
    y = world_margin;
    if (vspeed < 0) vspeed = 0;
}
else if (y > room_height - world_margin) {
    y = room_height - world_margin;
    if (vspeed > 0) vspeed = 0;
}

if (fire_cooldown > 0) {
    fire_cooldown--;
}
if (thruster_cooldown > 0) {
    thruster_cooldown--;
}
if (i_frames > 0) {
    i_frames--;
    image_alpha = ((i_frames mod 4) < 2) ? 0.45 : 1;
} else {
    image_alpha = 1;
}

if (keyboard_check_pressed(ord("Q"))) {
    weapon_index--;

    if (weapon_index < 0) {
        weapon_index = array_length(available_weapons) - 1;
    }

    current_weapon_id = available_weapons[weapon_index];
}

if (keyboard_check_pressed(ord("E"))) {
    weapon_index++;

    if (weapon_index >= array_length(available_weapons)) {
        weapon_index = 0;
    }

    current_weapon_id = available_weapons[weapon_index];
}

for (var slot = 0; slot < array_length(available_weapons); slot++) {
    if (keyboard_check_pressed(ord(string(slot + 1)))) {
        weapon_index = slot;
        current_weapon_id = available_weapons[weapon_index];
    }
}

if (mouse_check_button(mb_left) && fire_cooldown <= 0 && !global.game_over) {
    var weapon = global.fire_weapon(id, current_weapon_id, image_angle);
    fire_cooldown = weapon.cooldown;
}

if (hp <= 0) {
    if (!global.game_over) {
        global.lives--;

        if (global.lives <= 0) {
            global.game_over = true;
        } else {
            global.respawn_timer = 90;
        }
    }

    effect_create_above(ef_firework, x, y, 2, c_aqua);
    instance_destroy();
}
