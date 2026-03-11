hp -= other.damage;
var hit_fx_colour = other.hit_fx_colour;
global.resolve_projectile_hit(other);

effect_create_above(ef_firework, x, y, 1, hit_fx_colour);

if (hp <= 0) {
    global.score += points;
    instance_destroy();
}
