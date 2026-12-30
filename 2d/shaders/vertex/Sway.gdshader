shader_type canvas_item;

uniform float sway_value = 30.0;
uniform float sway_speed = 3.5;
uniform float anchor = 0.5;

void vertex() {
	vec2 final_vector = VERTEX;
	float distortion = sin(TIME * sway_speed) * sway_value;

	if (UV.y < anchor) {
		final_vector += vec2(distortion * (1.0 - UV.y), 0.0);
	}

	VERTEX = final_vector;
}
