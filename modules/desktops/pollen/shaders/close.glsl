vec4 animation(vec2 uv) {
  float t = umbriel_clamped_progress;

  if (t <= 0.0) {
    return umbriel_sample(uv);
  }

  if (t >= 1.0) {
    return vec4(0.0);
  }

  float scale = mix(1.0, 0.97, t);
  float opacity = 1.0 - smoothstep(0.0, 1.0, t);

  return sampleScaled(uv, vec2(scale)) * opacity;
}
