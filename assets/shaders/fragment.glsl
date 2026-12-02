precision highp float;

uniform float u_time;
uniform vec2 u_resolution;
uniform vec2 u_mouse;
uniform vec2 u_offset;
uniform float u_intensity;

varying vec2 vUv;

float hash(vec2 p) {
  return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453123);
}

float noise(vec2 p) {
  vec2 i = floor(p);
  vec2 f = fract(p);
  vec2 u = f * f * (3.0 - 2.0 * f);
  return mix(
    mix(hash(i + vec2(0.0, 0.0)), hash(i + vec2(1.0, 0.0)), u.x),
    mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), u.x),
    u.y
  );
}

float doubleRingGlow(vec2 p, vec2 center, float radius, float gap, float speed) {
  vec2 rel = p - center;
  float distToCircle = abs(length(rel) - radius);

  float doubleLine = abs(distToCircle - gap);

  float angle = atan(rel.y, rel.x);
  float travelingGlint = sin(angle * 2.0 - u_time * speed) * 0.5 + 0.5;
  travelingGlint = pow(travelingGlint, 3.0);

  float core = 1.0 - smoothstep(0.0, 0.0045, doubleLine);
  float glow = (0.0015 + 0.0020 * travelingGlint) / (doubleLine + 0.006);

  return core * 1.4 + glow;
}

void main() {
  // Koordinat layar ternormalisasi
  vec2 uv = (gl_FragCoord.xy - 0.5 * u_resolution.xy) / u_resolution.y;
  vec2 mouse = (u_mouse - 0.5) * vec2(u_resolution.x / u_resolution.y, 1.0);

  // Distorsi kursor
  float mouseDist = length(uv - mouse);
  float mouseForce = smoothstep(0.45, 0.0, mouseDist) * 0.035;
  uv += normalize(uv - mouse + 0.0001) * mouseForce;

  // Gelombang organik & offset perpindahan halaman
  float flow = noise(uv * 3.5 + u_time * 0.35) * 0.012;
  vec2 warpedUv = uv + vec2(flow, -flow) - u_offset;

  // Gerakan orbital drift
  vec2 drift1 = vec2(sin(u_time * 0.4), cos(u_time * 0.35)) * 0.04;
  vec2 drift2 = vec2(cos(u_time * 0.3), sin(u_time * 0.42)) * 0.045;

  // Cincin ganda 1
  vec2 center1 = vec2(0.32, 0.28) + drift1;
  float ring1 = doubleRingGlow(warpedUv, center1, 0.58, 0.018, 1.4);

  // Cincin ganda 2
  vec2 center2 = vec2(-0.24, -0.34) + drift2;
  float ring2 = doubleRingGlow(warpedUv, center2, 0.54, 0.018, -1.1);

  // Penjumlahan cahaya
  float totalEnergy = (ring1 + ring2) * u_intensity;

  // Palet warna emas neon
  vec3 bgObsidian = vec3(0.02, 0.02, 0.04);
  vec3 deepAmber  = vec3(0.85, 0.42, 0.02);
  vec3 neonGold   = vec3(1.00, 0.82, 0.18);
  vec3 whiteHot   = vec3(1.00, 0.97, 0.85);

  // Transisi warna
  vec3 goldColor = mix(deepAmber, neonGold, clamp(totalEnergy * 0.75, 0.0, 1.0));
  goldColor = mix(goldColor, whiteHot, clamp(pow(totalEnergy * 0.45, 2.0), 0.0, 1.0));

  vec3 finalColor = bgObsidian + goldColor * totalEnergy;

  // Palet di atas ditulis dalam ruang sRGB, ubah ke linear sebelum tone mapping
  finalColor = pow(finalColor, vec3(2.2));

  // Tone mapping agar area terang tidak overexpose
  finalColor = finalColor / (finalColor + vec3(1.0));

  gl_FragColor = vec4(finalColor, 1.0);
}