shader_type canvas_item;
uniform vec3 color: source_color;
uniform float radius: hint_range(0.0, 1.0, 0.01) = 0.5;
uniform float thickness: hint_range(0.0, 1.0, 0.01) = 0.05;

void fragment() {
	float outter_circle = step(distance(vec2(0.5), UV), radius);
	float inner_circle = step(distance(vec2(0.5), UV), radius - thickness);
	
	COLOR.a = outter_circle - inner_circle;
	COLOR.rgb = color;
}
