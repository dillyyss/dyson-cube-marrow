// Dyson Cube Project 1.0.5 rail_beam.vsh adapted for Marrow (MIT).
#version 450
layout(location=0) in vec3 Position;
layout(location=1) in vec2 params;
layout(location=2) in vec4 Color;
layout(set=0,binding=0,std140) uniform FrameUbo {
    mat4 viewProj; vec4 camPosFov; vec4 viewportTimePt; vec4 camRotRd; vec4 pad;
} u0;
layout(location=0) out vec4 vColor;
layout(location=1) out float vX;
layout(location=2) out vec2 vRC;
layout(location=3) flat out float uTime;
layout(location=4) flat out float uIntensity;
void main() {
    gl_Position = u0.viewProj * vec4(Position,1.);
    vColor = Color;
    vX = Position.x;
    vRC = Position.yz;
    uTime = params.x;
    uIntensity = params.y;
}
