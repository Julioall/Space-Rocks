/// obj_rock - Collision with obj_bullet

var hit_fx_colour = other.hit_fx_colour;
global.resolve_projectile_hit(other);
effect_create_above(ef_firework, x, y, 1, hit_fx_colour);

direction = random(360);

var is_round_large = (sprite_index == meteor_large || sprite_index == meteor_detailedLarge);
var is_square_large = (sprite_index == meteor_squareLarge || sprite_index == meteor_squareDetailedLarge);
var is_round_small = (sprite_index == meteor_small || sprite_index == meteor_detailedSmall);
var is_square_small = (sprite_index == meteor_squareSmall || sprite_index == meteor_squareDetailedSmall);

if (hit_state == 0) {
    if (is_round_large) sprite_index = meteor_detailedLarge;
    if (is_square_large) sprite_index = meteor_squareDetailedLarge;
    hit_state = 1;
    global.score += 10;
}
else if (hit_state == 1) {
    var spr_small = is_round_large ? meteor_small : meteor_squareSmall;

    sprite_index = spr_small;

    var other_small = instance_create_layer(x, y, "Instances", obj_meteor);
    other_small.sprite_index = spr_small;

    hit_state = 2;
    other_small.hit_state = 2;

    var ang = irandom(359);
    var off = 10;
    other_small.x += lengthdir_x(off, ang);
    other_small.y += lengthdir_y(off, ang);

    direction = random(360);
    other_small.direction = random(360);
    speed = 1.6 + random(0.6);
    other_small.speed = 1.6 + random(0.6);

    image_angle = random(360);
    other_small.image_angle = random(360);
    global.score += 20;
}
else if (hit_state == 2) {
    if (is_round_small) sprite_index = meteor_detailedSmall;
    if (is_square_small) sprite_index = meteor_squareDetailedSmall;
    hit_state = 3;
    global.score += 35;
}
else {
    global.score += 75;
    instance_destroy();
}
