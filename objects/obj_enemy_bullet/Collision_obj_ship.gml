if (other.i_frames <= 0) {
    other.hp = max(other.hp - damage, 0);
    other.i_frames = 20;
}

instance_destroy();
