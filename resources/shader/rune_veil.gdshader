shader_type canvas_item;
render_mode unshaded;

uniform sampler2D world : hint_screen_texture, filter_linear, repeat_disable;
uniform vec2 center;
uniform float amount;

void fragment() {
	vec2 offset = SCREEN_UV - center;
	float radius = length(offset / SCREEN_PIXEL_SIZE) * SCREEN_PIXEL_SIZE.y;
	// Ease the last frame of combat to a stop, keeping the HUD at the edges still.
	float lens = 1.0 - smoothstep(0.13, 0.46, radius);
	vec3 scene = texture(world, SCREEN_UV - offset * lens * amount * 0.13).rgb;
	float shade = smoothstep(0.038, 0.22, radius) * (0.54 + 0.24 * smoothstep(0.3, 0.8, radius));
	COLOR = vec4(mix(scene, vec3(0.008, 0.021, 0.035), shade * amount), 1.0);
}
