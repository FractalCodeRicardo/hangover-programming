#version 330

out vec4 color;
uniform float time;

vec4 randomColor(vec2 p) {
  float t = length(p) * time * 0.01;
  return vec4(
      abs(sin(t)) * 0.5,
      abs(cos(t)) * 0.8,
      abs(sin(t)) * 0.8,
      1
  );
}
void main() {
  float sizePoint = 5;
  vec2 p = (gl_FragCoord.xy / sizePoint) * time* 2;

  int x = int(p.x);
  int y = int(p.y);

  vec4 green = vec4(0.4, 1, 0.5, 1);
  bool inside = (x & y ) == 0;

  if (inside)
    color = green;
  else
    color = randomColor(p);
}
