var edge_padding = 56;

if (x < edge_padding) {
    x = edge_padding;
    direction = 180 - direction;
}
else if (x > room_width - edge_padding) {
    x = room_width - edge_padding;
    direction = 180 - direction;
}

if (y < edge_padding) {
    y = edge_padding;
    direction = 360 - direction;
}
else if (y > room_height - edge_padding) {
    y = room_height - edge_padding;
    direction = 360 - direction;
}

image_angle += rotation_speed;
