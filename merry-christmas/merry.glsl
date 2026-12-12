#version 330

out vec4 color;

vec2 rotate(vec2 p, float angle) {
  float rad = radians(angle);
  float s = sin(rad);
  float c = cos(rad);

  return vec2(
    p.x * c - p.y * s,
    p.x * s + p.y * c
  );
}

vec4 head(vec2 uv) {
  float d = length(uv);
  float r = step(d, 0.25);

  return vec4(r, r, 0, r);
}

vec4 hatBall(vec2 uv) {
  float d = length(uv - vec2(0, 0.47));

  if (d < 0.03) {
    return vec4(1,1,1,1);
  }

  return vec4(0);
}

vec4 background(vec2 uv, vec4 currentColor) {
  if (currentColor.a == 1 ) {
    return currentColor;
  }
  
  uv = uv * 10;
  float d = length(fract(uv) -0.5);
  float circle = smoothstep(0.2, 0.05, d);
  
  vec4 green = vec4(0, 1,0,1);
  vec4 circles = vec4(circle, circle, circle, 1);

  return mix(green, circles, 0.5);
}

vec4 eye(vec2 uv, float angle) {
  vec2 center = rotate(vec2(0.15, 0), angle);
  float d = length(uv - center);

  if (d < 0.03) {
    return vec4(vec3(0), 1);
  }

  return vec4(0);
}

vec4 nose(vec2 uv) {
  float d = length(uv);
  float r = step(d, 0.05);

  return vec4(r, 0, 0, r);
}

vec4 smile(vec2 uv) {
  if (uv.y > 0)
    return vec4(0);

  float d = length(uv);

  if (d > 0.18 && d < 0.19)
    return vec4(vec3(1, 0.3, 0.5), 1);

    return vec4(0);
}

vec4 hat(vec2 uv) {
  uv.y = uv.y * -1;

  uv.y += 0.46;
  float a = step(uv.y, 0.25);
  float b = step(-uv.y, uv.x * 1.732);
  float c = step(-uv.y, -uv.x * 1.732);

  float r = a * b * c;

  return vec4(r, 0, 0, r);
}

void main() {
  vec2 uv = gl_FragCoord.xy / 800;
  uv = uv - 0.5;

  vec4 colorHead = head(uv);
  vec4 colorLeftEye = eye(uv, 135);
  vec4 colorRightEye = eye(uv, 45);
  vec4 colorNose = nose(uv);
  vec4 colorSmile = smile(uv);
  vec4 colorHat = hat(uv);
  vec4 colorHatBall = hatBall(uv);

  color = vec4(0);
  color = mix(color, colorHead, colorHead.a);
  color = mix(color, colorLeftEye, colorLeftEye.a);
  color = mix(color, colorRightEye, colorRightEye.a);
  color = mix(color, colorNose, colorNose.a);
  color = mix(color, colorSmile, colorSmile.a);
  color = mix(color, colorHat, colorHat.a);
  color = mix(color, colorHatBall, colorHatBall.a);


  vec4 colorBg = background(uv, color);
  color = mix(colorBg, color, color.a);
}
