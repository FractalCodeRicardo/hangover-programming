#version 330

out vec4 color;
uniform float time;

vec3 palette(float t)
{
  vec3 a = vec3(0.5, 0.5, 0.5);
  vec3 b = vec3(0.5, 0.5, 0.5);
  vec3 c = vec3(2.0, 1.0, 0.0);
  vec3 d = vec3(0.5, 0.2, 0.25);
  return a + b * cos(6.283185 * (c * t + d));
}

void main() {
  vec2 uv = gl_FragCoord.xy / 800.0;
  uv = uv - 0.5;
  uv = uv * 2.5;
  
  float rot_angle = time;
  mat2 rot = mat2(
      cos(rot_angle), -sin(rot_angle),
      sin(rot_angle), cos(rot_angle)
  );

  uv = uv * rot;

  float k = 3 + time * 0.3;
  float angle = atan(uv.y, uv.x);
  float rose_radius = abs(sin(time)) * cos(k * angle);
  float real_radius = length(uv);

  float t = abs(real_radius - rose_radius);
  t = smoothstep(0.0, 0.5, t);

  vec4 figcolor = vec4(palette(t), 1);
  vec4 bgcolor = vec4(palette(real_radius + time), 1);

  color = mix(figcolor, bgcolor, 0.5);
}
