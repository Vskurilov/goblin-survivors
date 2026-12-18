shader_type canvas_item;
#include "res://resources/shader/meadow_depth.gdshaderinc"

varying vec4 tint;

void vertex() {
	meadow_point = vec3((MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy, MODEL_MATRIX[3].y) - meadow_origin.xyy;
	tint = COLOR;
}

void fragment() {
	if (behind_scenery(meadow_point)) { discard; }
	// У голубого исходника зелёный задаёт тени, красный — блики граней.
	vec4 gem = texture(TEXTURE, UV);
	vec3 facets = mix(tint.rgb * min(gem.g * 1.45, 1.0), vec3(1.0), gem.r);
	COLOR = vec4(facets, gem.a * tint.a);
}
