// fraktal-anim.glsl -- variant of fraktal.glsl with an automatic path for the second parameter.
// Same map:  f(z) = z^2 - (|z|^2 - 1) + c,   i.e. Re f = 1 - 2y^2 + Re c,  Im f = 2xy + Im c.
// c = 0 is the map of the session (invariant unit circle, real axis -> fixed point 1).
// Without mouse input c follows a slow path around c = 0 that crosses the boundary of the
// bounded region of the parameter plane (the "fin": orbit of 0 bounded for -1 < Re c < 0.5,
// |Im c| up to ~0.45 near Re c = 0). While the mouse is pressed, the mouse overrides the path.
//
// MODE 0: pixel = z0, c = path/mouse (dynamic plane).  MODE 1: pixel = c, z0 = path/mouse (parameter plane).
// PATH 1: circle of radius 0.3 around 0 (stays inside the fin: the bounded set deforms but holds).
// PATH 2: breathing loop, radius 0 .. 0.65 (leaves the fin twice per turn: the set dissolves into dust and returns).
// PATH 3: sweep along the real axis -1 .. 0.5 (every real c is a fixed point of its own map: the real axis stays bounded).

#define MODE 0
#define PATH 2
#define MAX_ITER 300
#define BAILOUT 64.0
#define CENTER vec2(0.0, 0.0)
#define ZOOM 1.6
#define SPEED 0.12

vec2 f(vec2 z, vec2 c) {
    float r2 = dot(z, z);
    vec2 z2 = vec2(z.x*z.x - z.y*z.y, 2.0*z.x*z.y);
    return z2 - vec2(r2 - 1.0, 0.0) + c;
}

vec3 palette(float t) {
    return 0.5 + 0.5*cos(6.28318*(t + vec3(0.0, 0.33, 0.67)));
}

vec2 path(float t) {
#if PATH == 1
    return 0.3*vec2(cos(t), sin(t));
#elif PATH == 2
    float r = 0.325*(1.0 - cos(0.37*t));
    return r*vec2(cos(t), sin(t));
#else
    return vec2(-0.25 + 0.75*sin(0.5*t), 0.0);
#endif
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (2.0*fragCoord - iResolution.xy) / iResolution.y;
    vec2 p = CENTER + uv*ZOOM;

    vec2 m = path(SPEED*iTime);
    if (iMouse.z > 0.0)                                   // mouse pressed: override
        m = (2.0*iMouse.xy - iResolution.xy) / iResolution.y * 1.5;

    vec2 z, c;
#if MODE == 0
    z = p; c = m;
#else
    z = m; c = p;
#endif

    float trap = 1e9;                                     // min | |z|^2 - 1 | along the orbit
    float r2 = dot(z, z);
    int i;
    for (i = 0; i < MAX_ITER; i++) {
        z = f(z, c);
        r2 = dot(z, z);
        trap = min(trap, abs(r2 - 1.0));
        if (r2 > BAILOUT*BAILOUT) break;
    }

    vec3 col;
    if (i < MAX_ITER) {
        float sn = float(i) + 1.0 - log2(0.5*log(r2) / log(BAILOUT));
        col = palette(0.15*sqrt(max(sn, 0.0)) + 0.55);
        col *= 0.6 + 0.4*exp(-0.02*sn);
    } else {
        col = vec3(0.02, 0.02, 0.04) + 0.6*palette(2.0*trap + 0.1)*exp(-3.0*trap);
    }

    // small marker of the current parameter (MODE 0: where c is; MODE 1: where z0 is)
    float d = length(uv*ZOOM - m);
    col = mix(vec3(1.0, 0.95, 0.6), col, smoothstep(0.012, 0.02, d));

    fragColor = vec4(col, 1.0);
}
