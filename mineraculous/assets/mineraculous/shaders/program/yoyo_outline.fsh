#version 150

uniform sampler2D DiffuseSampler;
uniform sampler2D MaskDepthSampler;
uniform sampler2D SceneDepthSampler;
uniform float Radius;

out vec4 fragColor;

const vec4 OUTLINE_COLOR = vec4(1.0);
const vec4 NO_OUTLINE = vec4(0.0);
const float NEAR = 0.05;
const float FAR = 1024.0;
// Anything closer than this behind the yoyo (like its rope) counts as touching it, so it isn't outlined over.
const float MIN_GAP = 0.5;

float linearDepth(float depth) {
    float ndc = depth * 2.0 - 1.0;
    return 2.0 * NEAR * FAR / (FAR + NEAR - ndc * (FAR - NEAR));
}

void main() {
    ivec2 pixel = ivec2(gl_FragCoord.xy);
    if (texelFetch(DiffuseSampler, pixel, 0).a > 0.0) {
        fragColor = NO_OUTLINE;
        return;
    }
    ivec2 maxPixel = textureSize(DiffuseSampler, 0) - 1;
    int radius = int(Radius);
    float nearestDepth = 2.0;
    for (int x = -radius; x <= radius; x++) {
        for (int y = -radius; y <= radius; y++) {
            ivec2 neighbor = clamp(pixel + ivec2(x, y), ivec2(0), maxPixel);
            if (texelFetch(DiffuseSampler, neighbor, 0).a > 0.0)
                nearestDepth = min(nearestDepth, texelFetch(MaskDepthSampler, neighbor, 0).r);
        }
    }
    if (nearestDepth > 1.0) {
        fragColor = NO_OUTLINE;
        return;
    }
    float sceneDepth = texelFetch(SceneDepthSampler, pixel, 0).r;
    fragColor = linearDepth(sceneDepth) - linearDepth(nearestDepth) >= MIN_GAP ? OUTLINE_COLOR : NO_OUTLINE;
}
