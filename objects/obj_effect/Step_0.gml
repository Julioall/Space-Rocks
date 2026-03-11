if (!initialized) {
    initialized = true;
    image_angle = fire_angle;
}

lifetime--;
image_alpha = max(lifetime / 8, 0);
image_xscale += 0.015;
image_yscale += 0.015;

if (lifetime <= 0) {
    instance_destroy();
}
