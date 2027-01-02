vec4 animation(vec2 uv) {
  float t = umbriel_clamped_progress;

  if (t <= 0.0) {
    return vec4(0.0);
  }

  if (t >= 1.0) {
    return umbriel_sample(uv);
  }

  float scale = mix(0.96, 1.0, t);
  float opacity = smoothstep(0.0, 0.75, t);

  return sampleScaled(uv, vec2(scale)) * opacity;
}
