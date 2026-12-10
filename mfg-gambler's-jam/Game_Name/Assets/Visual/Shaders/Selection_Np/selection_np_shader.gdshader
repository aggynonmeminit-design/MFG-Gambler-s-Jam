shader_type canvas_item;

uniform vec4 middle_color : source_color;
uniform vec4 middle_replace_color : source_color;
uniform float middle_color_threshold : hint_range(0.01, 1.0, 0.001);

uniform vec4 kick_corner_color : source_color;
uniform vec4 kick_corner_replace_color : source_color;
uniform float kick_corner_color_threshold : hint_range(0.01, 1.0, 0.001);

uniform vec4 roll_corner_color : source_color;
uniform vec4 roll_corner_replace_color : source_color;
uniform float roll_corner_color_threshold : hint_range(0.01, 1.0, 0.001);

uniform vec4 kick_fill_color : source_color;
uniform vec4 kick_fill_replace_color : source_color;
uniform float kick_fill_color_threshold : hint_range(0.01, 1.0, 0.001);

uniform vec4 roll_fill_color : source_color;
uniform vec4 roll_fill_replace_color : source_color;
uniform float roll_fill_color_threshold : hint_range(0.01, 1.0, 0.001);

//=====================================================================================================================//

void fragment() {
	vec4 tex_color = texture(TEXTURE, UV);
	
	float middle_distance = length(tex_color.rgb - middle_color.rgb);
	float kick_corner_distance = length(tex_color.rgb - kick_corner_color.rgb);
	float roll_corner_distance = length(tex_color.rgb - roll_corner_color.rgb);
	float kick_fill_distance = length(tex_color.rgb - kick_fill_color.rgb);
	float roll_fill_distance = length(tex_color.rgb - roll_fill_color.rgb);
	
	if(middle_distance < middle_color_threshold){
	tex_color = middle_replace_color;
	}
	else if(kick_corner_distance < kick_corner_color_threshold){
		tex_color = kick_corner_replace_color;
	}
	else if(roll_corner_distance < roll_corner_color_threshold){
		tex_color = roll_corner_replace_color;
	}
	else if(kick_fill_distance < kick_fill_color_threshold){
		tex_color = kick_fill_replace_color;
	}
	else if(roll_fill_distance < roll_fill_color_threshold){
		tex_color = roll_fill_replace_color;
	}
	
	COLOR = tex_color;
}
