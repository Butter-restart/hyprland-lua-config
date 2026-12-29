#version 300 es
precision highp float;
in vec2 v_texcoord;
uniform sampler2D tex;
out vec4 fragColor;

float rand(float n) { return fract(sin(n * 91.345) * 47453.5453); }

void main() {
    vec2 uv = v_texcoord;
    float band = floor(uv.y * 28.0);
    if (rand(band) > 0.78) uv.x += (rand(band + 7.0) - 0.5) * 0.045;
    float r = texture(tex, uv + vec2(0.006, 0.0)).r;
    float g = texture(tex, uv).g;
    float b = texture(tex, uv - vec2(0.006, 0.0)).b;
    float line = mod(floor(gl_FragCoord.y), 3.0) == 0.0 ? 0.82 : 1.0;
    fragColor = vec4(vec3(r, g, b) * line, 1.0);
}
