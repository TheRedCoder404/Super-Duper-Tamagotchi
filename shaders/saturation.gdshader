shader_type canvas_item;
// Changes the colors of a sprite:
// - saturation: 1.0 = normal colors, 0.0 = completely grey
// - tint_color: the sprite gets multiplied with this color (white = no change)

uniform float saturation : hint_range(0.0, 1.0) = 1.0;
uniform vec4 tint_color : source_color = vec4(1.0);

void fragment() {
	// In Godot 4, COLOR already contains the color of the texture.
	vec4 color = COLOR;

	// Grey value of the pixel (how bright it looks to the human eye).
	float grey = dot(color.rgb, vec3(0.299, 0.587, 0.114));
	color.rgb = mix(vec3(grey), color.rgb, saturation);

	color.rgb *= tint_color.rgb;

	COLOR = color;
}
