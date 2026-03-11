hp -= other.damage;
with (other) instance_destroy();

effect_create_above(ef_firework, x, y, 1, c_lime);

if (hp <= 0) {
    global.score += points;
    instance_destroy();
}
