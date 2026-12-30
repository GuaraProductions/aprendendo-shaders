shader_type canvas_item;

uniform float offset_red = 0.0;
uniform float offset_green = 2.094;
uniform float offset_blue = 4.188;

uniform float time_scale = 2.5;

float time_normalized() {
	return TIME * time_scale;
}

void fragment() {
	float t = time_normalized();
	vec3 rgb = vec3(
		0.5 + 0.5 * cos(t + offset_red),
		0.5 + 0.5 * cos(t + offset_green),
		0.5 + 0.5 * cos(t + offset_blue)
	);
	vec4 tex = texture(TEXTURE, UV);
	COLOR = vec4(tex.rgb * rgb, tex.a);
}
