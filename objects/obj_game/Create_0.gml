randomize();

global.score = 0;
global.wave = 1;
global.lives = 3;
global.game_over = false;
global.respawn_timer = 0;
global.meteor_spawn_timer = 0;
global.enemy_spawn_timer = 0;
global.game_over_cleanup_done = false;
global.current_zone_name = "Espaco Profundo";
global.current_zone_tier = 0;
global.weapon_defs = [
    { id: "player_blaster", label: "Blaster", bullet_object: obj_bullet, bullet_sprite: Laser_Bullet_5210, cooldown: 6, bullet_speed: 20, max_speed: 20, acceleration: 0, damage: 1, shots: 1, spread: 0, inaccuracy: 0, lifetime: 80, scale: 0.45, hit_fx_colour: c_aqua, muzzle: 30, pierce: 1, turn_rate: 0, homing_range: 0, seek_object: obj_enemy },
    { id: "player_scatter", label: "Scatter", bullet_object: obj_bullet, bullet_sprite: Laser_Bullet_51050, cooldown: 14, bullet_speed: 18, max_speed: 18, acceleration: 0, damage: 1, shots: 5, spread: 24, inaccuracy: 1.5, lifetime: 28, scale: 0.42, hit_fx_colour: c_yellow, muzzle: 28, pierce: 1, turn_rate: 0, homing_range: 0, seek_object: obj_enemy },
    { id: "player_rail", label: "Rail", bullet_object: obj_bullet, bullet_sprite: Laser_Bullet_51170, cooldown: 24, bullet_speed: 28, max_speed: 28, acceleration: 0, damage: 2, shots: 1, spread: 0, inaccuracy: 0, lifetime: 70, scale: 0.56, hit_fx_colour: c_lime, muzzle: 34, pierce: 4, turn_rate: 0, homing_range: 0, seek_object: obj_enemy },
    { id: "player_missile", label: "Missile", bullet_object: obj_bullet, bullet_sprite: Laser_Bullet_11977, cooldown: 20, bullet_speed: 10, max_speed: 18, acceleration: 0.35, damage: 3, shots: 1, spread: 0, inaccuracy: 0, lifetime: 110, scale: 0.60, hit_fx_colour: c_orange, muzzle: 26, pierce: 1, turn_rate: 4, homing_range: 900, seek_object: obj_enemy },
    { id: "enemy_pulse", label: "Pulse", bullet_object: obj_enemy_bullet, bullet_sprite: Laser_Bullet_5, cooldown: 0, bullet_speed: 12, max_speed: 12, acceleration: 0, damage: 10, shots: 1, spread: 0, inaccuracy: 1, lifetime: 80, scale: 0.34, hit_fx_colour: c_red, muzzle: 28, pierce: 1, turn_rate: 0, homing_range: 0, seek_object: obj_ship },
    { id: "enemy_spread", label: "Spread", bullet_object: obj_enemy_bullet, bullet_sprite: Laser_Bullet_51050, cooldown: 0, bullet_speed: 11, max_speed: 11, acceleration: 0, damage: 7, shots: 3, spread: 18, inaccuracy: 2, lifetime: 55, scale: 0.32, hit_fx_colour: c_yellow, muzzle: 26, pierce: 1, turn_rate: 0, homing_range: 0, seek_object: obj_ship },
    { id: "enemy_artillery", label: "Artillery", bullet_object: obj_enemy_bullet, bullet_sprite: Laser_Bullet_5610, cooldown: 0, bullet_speed: 8, max_speed: 8, acceleration: 0, damage: 20, shots: 1, spread: 0, inaccuracy: 5, lifetime: 95, scale: 0.55, hit_fx_colour: c_purple, muzzle: 32, pierce: 2, turn_rate: 0, homing_range: 0, seek_object: obj_ship },
    { id: "enemy_seeker", label: "Seeker", bullet_object: obj_enemy_bullet, bullet_sprite: Laser_Bullet_11977, cooldown: 0, bullet_speed: 8, max_speed: 14, acceleration: 0.20, damage: 12, shots: 1, spread: 0, inaccuracy: 2, lifetime: 120, scale: 0.42, hit_fx_colour: c_orange, muzzle: 28, pierce: 1, turn_rate: 2.8, homing_range: 1000, seek_object: obj_ship }
];
global.enemy_loadouts = [
    { id: "scout", min_tier: 1, max_tier: 2, sprite: enemy_A, role: "skirmisher", weapon_id: "enemy_pulse", preferred_range: 420, move_speed: 2.8, turn_speed: 2.8, fire_min: 46, fire_max: 72, fire_window: 16, hp: 3, points: 140, scale: 0.54, aim_inaccuracy: 2 },
    { id: "raider", min_tier: 1, max_tier: 3, sprite: enemy_B, role: "flanker", weapon_id: "enemy_spread", preferred_range: 280, move_speed: 2.4, turn_speed: 2.6, fire_min: 58, fire_max: 90, fire_window: 24, hp: 4, points: 180, scale: 0.58, aim_inaccuracy: 3 },
    { id: "sniper", min_tier: 2, max_tier: 4, sprite: enemy_C, role: "artillery", weapon_id: "enemy_artillery", preferred_range: 680, move_speed: 1.9, turn_speed: 1.9, fire_min: 78, fire_max: 118, fire_window: 12, hp: 5, points: 240, scale: 0.62, aim_inaccuracy: 4 },
    { id: "hunter", min_tier: 2, max_tier: 4, sprite: enemy_D, role: "hunter", weapon_id: "enemy_seeker", preferred_range: 460, move_speed: 2.5, turn_speed: 2.9, fire_min: 70, fire_max: 110, fire_window: 18, hp: 5, points: 260, scale: 0.64, aim_inaccuracy: 2 },
    { id: "guardian", min_tier: 3, max_tier: 4, sprite: enemy_E, role: "artillery", weapon_id: "enemy_pulse", preferred_range: 560, move_speed: 2.1, turn_speed: 2.3, fire_min: 36, fire_max: 56, fire_window: 20, hp: 7, points: 320, scale: 0.70, aim_inaccuracy: 1 }
];

global.get_weapon = function(_weapon_id) {
    for (var weapon_index = 0; weapon_index < array_length(global.weapon_defs); weapon_index++) {
        var weapon = global.weapon_defs[weapon_index];

        if (weapon.id == _weapon_id) {
            return weapon;
        }
    }

    return global.weapon_defs[0];
};

global.pick_enemy_loadout = function(_tier) {
    var candidates = [];

    for (var loadout_index = 0; loadout_index < array_length(global.enemy_loadouts); loadout_index++) {
        var loadout = global.enemy_loadouts[loadout_index];

        if (_tier >= loadout.min_tier && _tier <= loadout.max_tier) {
            candidates[array_length(candidates)] = loadout;
        }
    }

    if (array_length(candidates) <= 0) {
        return global.enemy_loadouts[0];
    }

    return candidates[irandom(array_length(candidates) - 1)];
};

global.resolve_projectile_hit = function(_projectile_id) {
    if (!instance_exists(_projectile_id)) {
        return;
    }

    with (_projectile_id) {
        pierce_remaining--;

        if (pierce_remaining <= 0) {
            instance_destroy();
        }
    }
};

global.fire_weapon = function(_shooter_id, _weapon_id, _fire_angle) {
    if (!instance_exists(_shooter_id)) {
        return global.get_weapon(_weapon_id);
    }

    var weapon = global.get_weapon(_weapon_id);
    var shot_total = max(1, weapon.shots);

    for (var shot_index = 0; shot_index < shot_total; shot_index++) {
        var shot_angle = _fire_angle;

        if (shot_total > 1) {
            var shot_t = shot_index / max(1, shot_total - 1);
            shot_angle += lerp(-weapon.spread * 0.5, weapon.spread * 0.5, shot_t);
        }

        if (weapon.inaccuracy > 0) {
            shot_angle += random_range(-weapon.inaccuracy, weapon.inaccuracy);
        }

        var forward_dir = shot_angle + 90;
        var muzzle_x = _shooter_id.x + lengthdir_x(weapon.muzzle, forward_dir);
        var muzzle_y = _shooter_id.y + lengthdir_y(weapon.muzzle, forward_dir);
        var projectile = instance_create_layer(muzzle_x, muzzle_y, "Instances", weapon.bullet_object);

        projectile.owner_id = _shooter_id;
        projectile.weapon_id = weapon.id;
        projectile.sprite_index = weapon.bullet_sprite;
        projectile.fire_angle = shot_angle;
        projectile.bullet_speed = weapon.bullet_speed;
        projectile.max_bullet_speed = weapon.max_speed;
        projectile.acceleration = weapon.acceleration;
        projectile.damage = weapon.damage;
        projectile.lifetime = weapon.lifetime;
        projectile.turn_rate = weapon.turn_rate;
        projectile.homing_range = weapon.homing_range;
        projectile.seek_object = weapon.seek_object;
        projectile.pierce_remaining = weapon.pierce;
        projectile.image_xscale = weapon.scale;
        projectile.image_yscale = weapon.scale;
        projectile.image_blend = c_white;
        projectile.hit_fx_colour = weapon.hit_fx_colour;
    }

    return weapon;
};

world_safe_radius = 480;
desired_meteor_count = 22;
enemy_zones = [
    { name: "Fronteira Boreal", x: room_width * 0.50, y: room_height * 0.22, radius: 640, tier: 1, population_target: 2 },
    { name: "Ruinas do Oeste", x: room_width * 0.22, y: room_height * 0.34, radius: 680, tier: 2, population_target: 3 },
    { name: "Cinturao de Orion", x: room_width * 0.78, y: room_height * 0.28, radius: 720, tier: 2, population_target: 3 },
    { name: "Fratura do Sul", x: room_width * 0.34, y: room_height * 0.78, radius: 820, tier: 3, population_target: 4 },
    { name: "Anel do Vazio", x: room_width * 0.76, y: room_height * 0.74, radius: 900, tier: 4, population_target: 5 }
];

spawn_player = function() {
    var ship = instance_create_layer(room_width * 0.5, room_height * 0.5, "Instances", obj_ship);
    ship.hspeed = 0;
    ship.vspeed = 0;
    return ship;
};

spawn_meteor = function() {
    var margin = 96;
    var ship_x = room_width * 0.5;
    var ship_y = room_height * 0.5;

    if (instance_exists(obj_ship)) {
        var ship = instance_find(obj_ship, 0);
        ship_x = ship.x;
        ship_y = ship.y;
    }

    var sx = ship_x;
    var sy = ship_y;
    var found_spot = false;

    repeat (20) {
        sx = random_range(margin, room_width - margin);
        sy = random_range(margin, room_height - margin);

        if (point_distance(sx, sy, ship_x, ship_y) >= world_safe_radius) {
            found_spot = true;
            break;
        }
    }

    if (!found_spot) {
        var fallback_dir = random(360);
        sx = clamp(ship_x + lengthdir_x(768, fallback_dir), margin, room_width - margin);
        sy = clamp(ship_y + lengthdir_y(768, fallback_dir), margin, room_height - margin);
    }

    var meteor = instance_create_layer(sx, sy, "Instances", obj_meteor);
    meteor.direction = random(360);
    meteor.speed = random_range(0.9, 1.6);
    meteor.image_angle = random(360);
    return meteor;
};

spawn_enemy = function(_zone_index) {
    var zone = enemy_zones[_zone_index];
    var ship_exists = instance_exists(obj_ship);
    var ship_x = room_width * 0.5;
    var ship_y = room_height * 0.5;

    if (ship_exists) {
        var ship = instance_find(obj_ship, 0);
        ship_x = ship.x;
        ship_y = ship.y;
    }

    var ex = zone.x;
    var ey = zone.y;

    repeat (16) {
        var spawn_dir = random(360);
        var spawn_dist = random(zone.radius * 0.65);
        ex = clamp(zone.x + lengthdir_x(spawn_dist, spawn_dir), 96, room_width - 96);
        ey = clamp(zone.y + lengthdir_y(spawn_dist, spawn_dir), 96, room_height - 96);

        if (!ship_exists || point_distance(ex, ey, ship_x, ship_y) >= 320) {
            break;
        }
    }

    var enemy = instance_create_layer(ex, ey, "Instances", obj_enemy);
    var loadout = global.pick_enemy_loadout(zone.tier);

    enemy.zone_index = _zone_index;
    enemy.zone_tier = zone.tier;
    enemy.zone_name = zone.name;
    enemy.home_x = ex;
    enemy.home_y = ey;
    enemy.patrol_radius = max(180, zone.radius * 0.40);
    enemy.awareness_range = 460 + (zone.tier * 180);
    enemy.leash_range = zone.radius + 260;
    enemy.enemy_role = loadout.role;
    enemy.weapon_id = loadout.weapon_id;
    enemy.preferred_range = loadout.preferred_range + ((zone.tier - 1) * 30);
    enemy.move_speed = loadout.move_speed + ((zone.tier - 1) * 0.10);
    enemy.turn_speed = loadout.turn_speed + ((zone.tier - 1) * 0.08);
    enemy.fire_delay_min = max(16, loadout.fire_min - ((zone.tier - 1) * 3));
    enemy.fire_delay_max = max(enemy.fire_delay_min + 8, loadout.fire_max - ((zone.tier - 1) * 5));
    enemy.fire_window = loadout.fire_window;
    enemy.aim_inaccuracy = max(0, loadout.aim_inaccuracy - ((zone.tier - 1) * 0.2));
    enemy.strafe_sign = choose(-1, 1);
    enemy.max_hp = loadout.hp + max(0, zone.tier - 1);
    enemy.hp = enemy.max_hp;
    enemy.points = loadout.points + ((zone.tier - 1) * 40);
    enemy.image_xscale = loadout.scale;
    enemy.image_yscale = enemy.image_xscale;
    enemy.fire_cooldown = irandom_range(enemy.fire_delay_min, enemy.fire_delay_max);
    enemy.direction = random(360);
    enemy.image_angle = enemy.direction - 90;
    enemy.sprite_index = loadout.sprite;

    return enemy;
};

zone_enemy_count = function(_zone_index) {
    zone_enemy_count_query = _zone_index;
    zone_enemy_count_result = 0;

    with (obj_enemy) {
        if (zone_index == other.zone_enemy_count_query) {
            other.zone_enemy_count_result++;
        }
    }

    return zone_enemy_count_result;
};

var star_count = clamp(round((room_width * room_height) / 180000), 120, 260);
for (var i = 0; i < star_count; i++) {
    instance_create_layer(irandom(room_width), irandom(room_height), "Instances", obj_star);
}

spawn_player();

repeat (desired_meteor_count) {
    spawn_meteor();
}

for (var i = 0; i < array_length(enemy_zones); i++) {
    repeat (enemy_zones[i].population_target) {
        spawn_enemy(i);
    }
}
