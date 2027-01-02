vec4 animation(vec2 uv) {
  float t = umbriel_clamped_progress;

  if (t <= 0.0 || t >= 1.0) {
    return umbriel_sample(uv);
  }

  float strength = pulse(t);
  vec2 scale = vec2(
    1.0 - 0.003 * strength,
    1.0 - 0.006 * strength
  );

  return sampleScaled(uv, scale);
}
