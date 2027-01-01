shader_type spatial;
render_mode unshaded, cull_disabled;

// rear fog lamp: 1 Hz pulse
void fragment() {
	float p = smoothstep(0.2, 0.8, 0.5 + 0.5 * sin(TIME * 6.2832));
	ALBEDO = vec3(1.0, 0.05, 0.02);
	ALPHA = mix(0.12, 1.0, p);
}
