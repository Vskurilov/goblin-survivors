shader_type canvas_item;
#include "res://resources/shader/meadow_depth.gdshaderinc"

uniform bool hero = false;
varying vec4 tint;

void vertex() {
	if (!hero && INSTANCE_CUSTOM.y > 1.0) {
		UV.x = (UV.x + INSTANCE_CUSTOM.x) / INSTANCE_CUSTOM.y;
	}
	meadow_point = vec3((MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy, MODEL_MATRIX[3].y) - meadow_origin.xyy;
	tint = COLOR;
}

void fragment() {
	if (behind_scenery(meadow_point)) { discard; }
	vec4 tex = texture(TEXTURE, UV);
	float amount = clamp((1.0 - tint.a) * 2.0, 0.0, 1.0);
	float luma = dot(tex.rgb, vec3(0.299, 0.587, 0.114));
	vec3 tinted = tint.rgb * (0.35 + 1.3 * luma);
	if (hero) {
		// Только дворф: узкий контур остаётся видимым даже во время вспышки.
		vec2 dx = vec2(TEXTURE_PIXEL_SIZE.x, 0.0);
		vec2 dy = vec2(0.0, TEXTURE_PIXEL_SIZE.y);
		float edge = max(max(texture(TEXTURE, UV + dx).a, texture(TEXTURE, UV - dx).a),
			max(texture(TEXTURE, UV + dy).a, texture(TEXTURE, UV - dy).a));
		COLOR = vec4(mix(tex.rgb, tinted, amount * 0.42), tex.a);
		if (tex.a < 0.1 && edge > 0.5) {
			COLOR = vec4(0.94, 1.0, 0.86, 1.0);
		}
	} else {
		COLOR = vec4(mix(tex.rgb, tinted, amount), tex.a);
	}
}
