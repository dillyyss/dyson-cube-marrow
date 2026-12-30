// Adapted from Dyson Cube Project 1.0.5 (MIT, see LICENSE)
#version 450
layout(location=0) in vec3 pos;
layout(location=1) in vec2 params;
layout(location=2) in vec4 tint;
layout(set=0,binding=0,std140) uniform FrameUbo {
    mat4 viewProj; vec4 camPosFov; vec4 viewportTimePt; vec4 camRotRd; vec4 pad;
} u0;
layout(location=0) out vec4 vColor;
layout(location=1) out vec3 vWorldPos;
layout(location=2) flat out float uTime;
layout(location=3) flat out float uValid;
layout(location=4) flat out vec3 uCamPos;
void main() {
    gl_Position = u0.viewProj * vec4(pos,1.);
    vWorldPos = pos;
    uCamPos = u0.camPosFov.xyz;
    uTime = params.x;
    uValid = params.y;
    vColor = tint;
}
