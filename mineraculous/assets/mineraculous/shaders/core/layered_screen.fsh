#version 150

uniform sampler2D DiffuseSampler;
uniform sampler2D SceneDepthSampler;

uniform float EffectDepth;

in vec2 texCoord;

out vec4 fragColor;

void main() {
    vec4 color = texture(DiffuseSampler, texCoord);
    if (color.a == 0.0) {
        discard;
    }
    fragColor = color;
    gl_FragDepth = min(EffectDepth, texture(SceneDepthSampler, texCoord).r);
}
