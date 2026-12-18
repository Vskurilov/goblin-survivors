shader_type canvas_item;
#include "res://resources/shader/meadow_depth.gdshaderinc"

void vertex() {
	meadow_point = vec3((MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy, MODEL_MATRIX[3].y) - meadow_origin.xyy;
}

void fragment() {
	if (behind_scenery(meadow_point)) { discard; }
}
