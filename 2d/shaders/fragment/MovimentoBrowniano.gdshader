shader_type canvas_item;

uniform float amplitude = 0.35;
uniform float frequencia = 4.0;
uniform float velocidade = 1.5;

float random(vec2 uv) {
	return fract(sin(dot(uv.xy, vec2(12.9898, 78.233))) * 43758.5453123);
}

float noise(float x) {
	float i = floor(x);
	float f = fract(x);
	float u = f * f * (3.0 - 2.0 * f);
	return mix(random(vec2(i, 0.0)), random(vec2(i + 1.0, 0.0)), u);
}

void fragment() {
	float x = UV.x;
	float t = TIME * velocidade;

	const int octaves = 4;
	float lacunarity = 2.0;
	float gain = 0.5;

	float y = 0.5;
	float p_frequencia = frequencia;
	float p_amplitude = amplitude;

	for (int i = 0; i < octaves; i++) {
		y += p_amplitude * (noise(p_frequencia * x + t) - 0.5);
		p_frequencia *= lacunarity;
		p_amplitude *= gain;
	}

	float espessura = 0.015;
	float linha = step(abs(UV.y - y), espessura);
	COLOR = vec4(vec3(linha), 1.0);
}
