if (fire_cooldown > 0) {
    fire_cooldown--;
}

var ship_in_range = false;
var target_dir = direction;

if (instance_exists(obj_ship)) {
    var ship = instance_find(obj_ship, 0);
    var dist_to_ship = point_distance(x, y, ship.x, ship.y);
    var dist_home_to_ship = point_distance(home_x, home_y, ship.x, ship.y);

    if (dist_to_ship <= awareness_range && dist_home_to_ship <= leash_range) {
        ship_in_range = true;
        target_dir = point_direction(x, y, ship.x, ship.y);
    }
}

if (ship_in_range) {
    var move_dir = target_dir;
    var facing_angle = target_dir - 90;

    switch (enemy_role) {
        case "flanker":
            if (dist_to_ship > preferred_range * 1.15) {
                move_dir = target_dir;
            }
            else if (dist_to_ship < preferred_range * 0.75) {
                move_dir = target_dir + 180;
            }
            else {
                move_dir = target_dir + (strafe_sign * 65);
            }
            break;

        case "artillery":
            if (dist_to_ship < preferred_range) {
                move_dir = target_dir + 180;
            }
            else if (dist_to_ship > preferred_range * 1.35) {
                move_dir = target_dir;
            }
            else {
                move_dir = target_dir + (strafe_sign * 20);
            }
            break;

        case "skirmisher":
            if (dist_to_ship > preferred_range * 1.10) {
                move_dir = target_dir;
            }
            else if (dist_to_ship < preferred_range * 0.70) {
                move_dir = target_dir + 180;
            }
            else {
                move_dir = target_dir + (strafe_sign * 35);
            }
            break;

        default:
            if (dist_to_ship > preferred_range) {
                move_dir = target_dir;
            }
            else if (dist_to_ship < preferred_range * 0.55) {
                move_dir = target_dir + 180;
            }
            else {
                move_dir = target_dir + (strafe_sign * 15);
            }
            break;
    }

    speed = move_speed;
    direction += clamp(angle_difference(move_dir, direction), -turn_speed, turn_speed);
    image_angle = facing_angle;

    if (fire_cooldown <= 0) {
        global.fire_weapon(id, weapon_id, facing_angle + random_range(-aim_inaccuracy, aim_inaccuracy));
        fire_cooldown = irandom_range(fire_delay_min, fire_delay_max);
        strafe_sign *= -1;
    }
} else {
    var dist_from_home = point_distance(x, y, home_x, home_y);

    if (dist_from_home > patrol_radius) {
        patrol_heading = point_direction(x, y, home_x, home_y);
        patrol_timer = irandom_range(20, 50);
    }
    else if (patrol_timer <= 0) {
        patrol_heading = random(360);
        patrol_timer = irandom_range(40, 110);
    }
    else {
        patrol_timer--;
    }

    speed = (dist_from_home > patrol_radius * 0.75) ? move_speed : (move_speed * 0.75);
    direction += clamp(angle_difference(patrol_heading, direction), -turn_speed, turn_speed);
    image_angle = direction - 90;
}

var edge_padding = 64;

if (x < edge_padding) {
    x = edge_padding;
    direction = 180 - direction;
    patrol_heading = direction;
}
else if (x > room_width - edge_padding) {
    x = room_width - edge_padding;
    direction = 180 - direction;
    patrol_heading = direction;
}

if (y < edge_padding) {
    y = edge_padding;
    direction = 360 - direction;
    patrol_heading = direction;
}
else if (y > room_height - edge_padding) {
    y = room_height - edge_padding;
    direction = 360 - direction;
    patrol_heading = direction;
}
