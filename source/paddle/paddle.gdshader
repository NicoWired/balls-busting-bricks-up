shader_type canvas_item;
uniform bool enabled = true;
uniform float speed = 1;

void fragment() {
	float og_alpha = COLOR.a;
	if (enabled) {
		COLOR.a = (0.75 + 0.25 * sin(TIME * speed)) * og_alpha;
		COLOR.rgb += vec3(0.75 + 0.25 * sin(TIME * speed)) * 0.1;
	}
}
