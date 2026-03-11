randomize();

global.score = 0;
global.wave = 1;
global.lives = 3;
global.game_over = false;
global.respawn_timer = 0;
global.meteor_spawn_timer = 0;
global.enemy_spawn_timer = 240;
global.game_over_cleanup_done = false;

spawn_player = function() {
    var ship = instance_create_layer(room_width * 0.5, room_height * 0.5, "Instances", obj_ship);
    ship.hspeed = 0;
    ship.vspeed = 0;
    return ship;
};

spawn_meteor = function() {
    var margin = 96;
    var sx = 0;
    var sy = 0;

    switch (irandom(3)) {
        case 0:
            sx = -margin;
            sy = irandom(room_height);
            break;
        case 1:
            sx = room_width + margin;
            sy = irandom(room_height);
            break;
        case 2:
            sx = irandom(room_width);
            sy = -margin;
            break;
        default:
            sx = irandom(room_width);
            sy = room_height + margin;
            break;
    }

    var meteor = instance_create_layer(sx, sy, "Instances", obj_meteor);
    meteor.direction = point_direction(sx, sy, room_width * 0.5, room_height * 0.5) + random_range(-25, 25);
    meteor.speed = random_range(0.9, 1.6);
    meteor.image_angle = random(360);
    return meteor;
};

spawn_enemy = function() {
    var margin = 128;
    var sx = 0;
    var sy = 0;

    switch (irandom(3)) {
        case 0:
            sx = -margin;
            sy = irandom(room_height);
            break;
        case 1:
            sx = room_width + margin;
            sy = irandom(room_height);
            break;
        case 2:
            sx = irandom(room_width);
            sy = -margin;
            break;
        default:
            sx = irandom(room_width);
            sy = room_height + margin;
            break;
    }

    var enemy = instance_create_layer(sx, sy, "Instances", obj_enemy);
    enemy.direction = point_direction(sx, sy, room_width * 0.5, room_height * 0.5);
    enemy.image_angle = enemy.direction - 90;
    return enemy;
};

for (var i = 0; i < 24; i++) {
    instance_create_layer(irandom(room_width), irandom(room_height), "Instances", obj_star);
}

spawn_player();

repeat (4) {
    spawn_meteor();
}
