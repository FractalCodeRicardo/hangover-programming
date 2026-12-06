#version 330

out vec4 color;
uniform float time;

vec3 palette( in float t)
{
    vec3 a = vec3(0.5, 0.5, 0.5);
    vec3 b = vec3(0.5, 0.5, 0.5);
    vec3 c = vec3(1, 1, 1);
    vec3 d = vec3(0, 0.33, 0.67);
    return a + b*cos( 6.283185*(c*t+d) );
}

void main() {
    vec2 uv = gl_FragCoord.xy / 800.0;
    uv = uv - 0.5;

    float radius = length(uv);
    float angle = atan(uv.y, uv.x) + time * 0.3;

    float slices = 8.0;
    float size = 6.28318 / slices;
    float a = mod(angle, size);
    a = abs(a - size / 2.0);
    
    vec2 inner_p = radius * vec2(cos(a), sin(a));
    float v = sin(inner_p.x * 10 + time * 0.5) * 
      sin(inner_p.y * 10 + time * 0.5);
    vec3 c = palette(v + time * 0.5);
    color = vec4(c, 1);
}
