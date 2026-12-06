#version 330

out vec4 color;
uniform float screenSize;
uniform float zoom;
uniform float angle;
uniform float time;

vec3 rotateY(vec3 p, float angle) {
  float c = cos(angle);
  float s = sin(angle);

  return vec3(
    c * p.x - s * p.z,
    p.y,
    s * p.x + c * p.z
  );
}

float distance(vec3 p) {
  p = rotateY(p, angle);
  int max_iter = 16;
  int i = 0;
  float radius = 0.0;
  vec3 zn = vec3(p);
  float d = 1.0;
  float power = abs(sin(time * 0.1)) * 8;

  while (i < max_iter) {
    radius = length(zn);

    if (radius > 1.5) {
      break;
    }

    float theta = atan(length(zn.xy), zn.z);
    float phi = atan(zn.y, zn.x);
    float r = pow(radius, power);

    d = pow(radius, power - 1) * power * d + 1.0;

    float sint = sin(theta * power);
    zn.x = r * sint * cos(phi * power);
    zn.y = r * sint * sin(phi * power);
    zn.z = r * cos(theta * power);

    zn += p;

    i += 1;
  }

  return 0.5 * log(radius) * radius / d;
}

bool march(vec3 origin, vec3 dir, out vec3 rayoutput) {
  int max_iter = 40;
  int i = 0;
  float depth = 0.0;
  vec3 ray;

  while (i < max_iter) {
    ray = origin + depth * dir;

    float d = distance(ray);

    if (d < 0.002)
      break;

    depth += d;

    i += 1;
  }

  rayoutput = ray;

  if (i == max_iter)
    return false;
  else
    return true;
}

vec3 gradient(vec3 p) {
  float e = 0.001;

  vec3 n = vec3(
      distance(p + vec3(e, 0, 0)) - distance(p - vec3(e, 0, 0)),
      distance(p + vec3(0, e, 0)) - distance(p - vec3(0, e, 0)),
      distance(p + vec3(0, 0, e)) - distance(p - vec3(0, 0, e))
    );

  return normalize(n);
}

// Base cosine palette: a + b * cos(2π * (c * t + d))
vec3 cosPalette(float t, vec3 a, vec3 b, vec3 c, vec3 d) {
  return a + b * cos(6.28318 * (c * t + d));
}

vec3 palette0(float t) {
  return cosPalette(t, vec3(0.5, 0.5, 0.5), vec3(0.5, 0.5, 0.5), vec3(1.0, 1.0, 1.0), vec3(0.00, 0.33, 0.67));
}

vec3 palette1(float t) {
  return cosPalette(t, vec3(0.5, 0.5, 0.5), vec3(0.5, 0.5, 0.5), vec3(1.0, 1.0, 1.0), vec3(0.00, 0.10, 0.20));
}

vec3 palette2(float t) {
  return cosPalette(t, vec3(0.5, 0.5, 0.5), vec3(0.5, 0.5, 0.5), vec3(1.0, 1.0, 1.0), vec3(0.30, 0.20, 0.20));
}

vec3 palette3(float t) {
  return cosPalette(t, vec3(0.5, 0.5, 0.5), vec3(0.5, 0.5, 0.5), vec3(1.0, 1.0, 0.5), vec3(0.80, 0.90, 0.30));
}

vec3 palette4(float t) {
  return cosPalette(t, vec3(0.5, 0.5, 0.5), vec3(0.5, 0.5, 0.5), vec3(1.0, 0.7, 0.4), vec3(0.00, 0.15, 0.20));
}

vec3 palette5(float t) {
  return cosPalette(t, vec3(0.5, 0.5, 0.5), vec3(0.5, 0.5, 0.5), vec3(2.0, 1.0, 0.0), vec3(0.50, 0.20, 0.25));
}

vec3 palette6(float t) {
  return cosPalette(t, vec3(0.8, 0.5, 0.4), vec3(0.2, 0.4, 0.2), vec3(2.0, 1.0, 1.0), vec3(0.00, 0.25, 0.25));
}

void main() {
  vec2 uv = gl_FragCoord.xy / screenSize;
  uv = -1 + 2.0 * uv;

  vec3 camera = vec3(0, 0, 2.5 + zoom);
  vec3 target = vec3(uv, 1.5);

  vec3 dir = target - camera;

  dir = normalize(dir);

  vec3 p;
  if (!march(camera, dir, p)) {
      color = vec4(0);
      return;
  }

  vec3 dp = gradient(p);

  vec3 light = normalize(vec3(-1.0, 1.0, 1.0));
  float diffuse = max(dot(dp, light), 0.0);
  float brightness = 0.08 + diffuse * 0.92;
  
  vec3 newColor = palette6(brightness);
  color = vec4(newColor, 1.0);
}
