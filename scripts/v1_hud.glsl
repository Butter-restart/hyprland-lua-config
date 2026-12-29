precision mediump float;
varying vec2 v_texcoord;
uniform sampler2D tex;
uniform float time;

float hash(float n) {
    return fract(sin(n) * 43758.5453123);
}

void main() {
    vec2 uv = v_texcoord;

    // Occasional micro-tear band (triggers briefly every few seconds)
    float glitchWindow = step(0.96, sin(time * 1.7) * sin(time * 4.3));
    float band = floor(uv.y * 28.0);
    float tear = (hash(band + floor(time * 24.0)) - 0.5) * 0.008 * glitchWindow;
    uv.x += tear;

    // Faint chromatic aberration (blood-red offset)
    float shift = 0.0012 + (0.0025 * glitchWindow);
    float r = texture2D(tex, vec2(uv.x + shift, uv.y)).r;
    float g = texture2D(tex, uv).g;
    float b = texture2D(tex, vec2(uv.x - shift, uv.y)).b;
    vec3 col = vec3(r, g, b);

    // Subtle horizontal scanlines
    float scanline = sin(v_texcoord.y * 1080.0 * 3.14159) * 0.02;
    col -= scanline;

    // Subtle edge vignette
    vec2 center = v_texcoord - 0.5;
    float vignette = smoothstep(0.78, 0.35, length(center));
    col *= mix(0.87, 1.0, vignette);

    gl_FragColor = vec4(col, 1.0);
}
