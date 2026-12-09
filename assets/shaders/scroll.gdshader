shader_type canvas_item;

uniform float horizontal = 0.0;
uniform float vertical = 0.0;

void vertex() {
	UV.x += TIME * horizontal;
	UV.y += TIME * vertical;
}
