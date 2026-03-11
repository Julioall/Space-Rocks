if (!initialized) {
    initialized = true;
    direction = fire_angle + 90;
    speed = bullet_speed;
    max_bullet_speed = max(max_bullet_speed, bullet_speed);
    image_angle = fire_angle;
}

if (turn_rate > 0 && instance_exists(seek_object)) {
    var target = instance_nearest(x, y, seek_object);

    if (target != noone) {
        var dist_to_target = point_distance(x, y, target.x, target.y);

        if (homing_range <= 0 || dist_to_target <= homing_range) {
            var target_dir = point_direction(x, y, target.x, target.y);
            direction += clamp(angle_difference(target_dir, direction), -turn_rate, turn_rate);
        }
    }
}

if (acceleration != 0) {
    if (acceleration > 0) {
        speed = min(speed + acceleration, max_bullet_speed);
    } else {
        speed = max(speed + acceleration, max_bullet_speed);
    }
}

image_angle = direction - 90;
lifetime--;

if (lifetime <= 0) {
    instance_destroy();
}
