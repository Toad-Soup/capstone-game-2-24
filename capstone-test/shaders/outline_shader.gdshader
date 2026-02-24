shader_type spatial;
render_mode cull_front, unshaded;

uniform float outline_size = 0.03;
uniform vec4 outline_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform bool enabled = false;

void vertex() {
    VERTEX += NORMAL * outline_size;
}

void fragment() {
	if (enabled){
		ALBEDO = outline_color.rgb;
	}
	else{
		ALPHA = 0.0;
	}
}
