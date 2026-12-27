// Dyson Cube Project 1.0.5 rail_electric.vsh adapted for Marrow (MIT).
#version 450
layout(location=0) in vec3 Position;
layout(location=1) in vec2 params;
layout(location=2) in vec4 Color;
layout(set=0,binding=0,std140) uniform FrameUbo {
    mat4 viewProj; vec4 camPosFov; vec4 viewportTimePt; vec4 camRotRd; vec4 pad;
} u0;
layout(location=0) out vec4 vColor;
layout(location=1) out float vGlow;
layout(location=2) out float vSpark;
layout(location=3) out float vPhase;
layout(location=4) out float vAlong;
layout(location=5) out float vSeed;
layout(location=6) flat out float uTime;
layout(location=7) flat out float uIntensity;
float hash(float n){ return fract(sin(n)*43758.5453); }

void main() {
    // base position
    uTime = params.x;
    uIntensity = params.y;
    gl_Position = u0.viewProj * vec4(Position, 1.0);

    // Pass through base color
    vColor = Color;

    // A little vertex-based shimmer to break up lines
    float t = uTime * 6.2831853;// tau seconds
    float phase = sin(dot(Position, vec3(3.1, 5.7, 2.3)) + t * 1.7);
    vGlow = 0.5 + 0.5 * phase;

    // Longitudinal phase along X helps us move spark highlights down the barrel
    float along = Position.x;
    vAlong = fract(along * 0.25);
    vPhase = fract(along * 0.75 + uTime * 0.8);

    // Stable seed per segment derived from YZ so parallel segments differ
    vSeed = hash(dot(Position.yz, vec2(12.9898, 78.233)));

    // Spark pulses: several narrow peaks over phase with slight seed offsets
    float s = 0.0;
    s += exp(-40.0 * pow(fract(vPhase + 0.03 + vSeed*0.11) - 0.5, 2.0));
    s += exp(-40.0 * pow(fract(vPhase + 0.41 + vSeed*0.07) - 0.5, 2.0));
    s += exp(-40.0 * pow(fract(vPhase + 0.77 + vSeed*0.19) - 0.5, 2.0));
    // scale by intensity for stronger sparks
    vSpark = clamp(s * (0.6 + 0.8 * uIntensity), 0.0, 3.0);
}
