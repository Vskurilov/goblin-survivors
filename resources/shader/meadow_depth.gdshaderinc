// Карта содержит координаты основания препятствия внутри участка, номер
// кадра в атласе и масштаб. Нулевой масштаб означает свободную ячейку.
uniform sampler2D meadow_cells : filter_nearest, repeat_disable;
uniform sampler2D meadow_atlas : filter_nearest, repeat_disable;
uniform vec2 meadow_origin;
uniform float meadow_cell_size = 0.0;
uniform float meadow_chunk_size;
varying vec3 meadow_point;

bool behind_scenery(vec3 point) {
	if (meadow_cell_size <= 0.0) {
		return false;
	}
	ivec2 cell = ivec2(floor(point.xy / meadow_cell_size));
	if (any(lessThan(cell, ivec2(0))) || any(greaterThanEqual(cell, textureSize(meadow_cells, 0)))) {
		return false;
	}
	vec4 obstacle = texelFetch(meadow_cells, cell, 0);
	if (obstacle.w == 0.0) {
		return false;
	}
	vec2 chunk = floor(point.xy / meadow_chunk_size) * meadow_chunk_size;
	vec2 base = chunk + obstacle.xy;
	if (point.z >= base.y) {
		return false;
	}
	vec2 tile = vec2(mod(obstacle.z, 4.0), floor(obstacle.z / 4.0));
	vec2 pixel = (point.xy - base) / obstacle.w + vec2(48.0, tile.y == 1.0 ? 71.0 : 66.0);
	if (any(lessThan(pixel, vec2(0.0))) || any(greaterThanEqual(pixel, vec2(96.0)))) {
		return false;
	}
	// Прозрачные края, просветы и полупрозрачная тень не скрывают бойца.
	return texelFetch(meadow_atlas, ivec2(tile * 96.0 + pixel), 0).a > 0.5;
}
