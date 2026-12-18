shader_type canvas_item;
render_mode unshaded;

void fragment() {
	// Use the original SVG silhouette, including icons with black fills.
	COLOR.rgb = mix(vec3(1.0, 0.99, 0.83), vec3(0.98, 0.64, 0.23), UV.y);
}
