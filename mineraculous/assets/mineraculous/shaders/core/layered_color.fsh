#version 150

#moj_import <fog.glsl>

uniform vec4 ColorModulator;
uniform float FogStart;
uniform float FogEnd;

in float vertexDistance;
in vec4 vertexColor;

out vec4 fragColor;

void main() {
    vec4 color = vertexColor * ColorModulator * linear_fog_fade(vertexDistance, FogStart, FogEnd);
    if (color.a == 0.0) {
        discard;
    }
    fragColor = color;
}
