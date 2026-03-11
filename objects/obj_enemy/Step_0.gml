move_wrap(true, true, 64);
speed = move_speed;

if (instance_exists(obj_ship)) {
    var ship = instance_find(obj_ship, 0);
    var target_dir = point_direction(x, y, ship.x, ship.y);
    direction += clamp(angle_difference(target_dir, direction), -turn_speed, turn_speed);

    if (fire_cooldown > 0) {
        fire_cooldown--;
    }

    if (fire_cooldown <= 0 && abs(angle_difference(target_dir, direction)) < 14) {
        var bullet = instance_create_layer(
            x + lengthdir_x(28, direction),
            y + lengthdir_y(28, direction),
            "Instances",
            obj_enemy_bullet
        );
        bullet.fire_angle = direction - 90;
        bullet.bullet_speed = 12;
        bullet.damage = 15;
        fire_cooldown = irandom_range(max(45, 90 - (global.wave * 4)), max(75, 135 - (global.wave * 6)));
    }
} else if (fire_cooldown > 0) {
    fire_cooldown--;
}

image_angle = direction - 90;
