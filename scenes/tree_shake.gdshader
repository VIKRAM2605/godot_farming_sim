shader_type canvas_item;

uniform float shake_intensity : hint_range(0.0, 20.0) = 0.0;
uniform float shake_speed : hint_range(0.0, 50.0) = 20.0;
void vertex() {
	vec2 shake = vec2(0.0);
	if(UV.y < 0.5){
		shake.x = sin(TIME * shake_speed + VERTEX.y) * shake_intensity;
	}
	VERTEX.xy += shake;
}

