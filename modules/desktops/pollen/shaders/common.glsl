// Shared helpers for Umbriel window animation shaders.

float pulse(float t) {
  float v = t * (1.0 - t);
  return 16.0 * v * v;
}

vec4 sampleScaled(vec2 uv, vec2 scale) {
  vec2 coord = (uv - 0.5) / scale + 0.5;

  if (any(lessThan(coord, vec2(0.0))) ||
      any(greaterThan(coord, vec2(1.0)))) {
    return vec4(0.0);
  }

  return umbriel_sample(coord);
}
