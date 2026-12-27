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
    float s = .5 + .5*sin(mod(round(uTime*20.),2000.)*.02);
    vec3 pulse = uValid > .5 ? vec3(.2+.3*(1.-s),.9*s+.4*(1.-s),.9)
                             : vec3(.8+.2*s,.2+.2*(1.-s),.1+.2*(1.-s));
    vColor = tint.a > .9 ? tint : vec4(floor(pulse*255.)/255.,tint.a);
}
