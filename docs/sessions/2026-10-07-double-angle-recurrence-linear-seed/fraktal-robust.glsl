// fraktal-robust.glsl -- fraktal.glsl with the defect Delta = |z|^2 - 1 carried as its own variable.
//
// Why: for c = 0 the unit circle is invariant and exactly neutral (radial Lyapunov exponent 0), and the sign of
// Delta is invariant: no interior point ever escapes. In float32 the plain iteration drives |Delta| to the
// machine floor ~1e-7 within ~50 steps, rounding flips the sign, nothing pulls the orbit back, and the
// zero-drift random walk eventually carries it past the bailout: with MAX_ITER = 300 about 75 % of the
// interior pixels are coloured as exterior. That is the "noise in the disk". Carrying Delta by its exact
// recursion removes it (0 spurious escapes in the numpy test, scripts/21_disk_speckle.py).
//
// Exact recursion for general c, with w = z^2 - |z|^2 + 1 = (1 - 2y^2, 2xy) and f = w + c:
//     Delta' = |w + c|^2 - 1 = 4 y^2 Delta + 2 (c . w) + |c|^2.
// At c = 0 this is Delta' = 4 y^2 Delta, the identity of the session. The point z is then projected onto the
// radius sqrt(1 + Delta) so that the two descriptions stay consistent; the angle keeps its own rounding,
// which is harmless (its chaos is genuine).
//
// INTERIOR 0: orbit trap min|Delta| as in fraktal.glsl (at c = 0 this is now a flat disk, as it should be).
// INTERIOR 1: colour by log10|Delta| after N steps, N cycling with time: the angle-doubling cascade,
//             smooth bands for small N, 2^N oscillations across the disk for large N. This texture is real.
//             The step count is an integer, so for a smooth animation the colour is blended between the
//             values after N+1 and N+2 steps with the fractional part of the time (SPEED = steps per second).

#define MODE 0
#define INTERIOR 1
#define MAX_ITER 300
#define BAILOUT 64.0
#define CENTER vec2(0.0, 0.0)
#define ZOOM 1.6
#define SPEED 1.0

vec2 w_of(vec2 z) {                                       // z^2 - (|z|^2 - 1)
    return vec2(1.0 - 2.0*z.y*z.y, 2.0*z.x*z.y);
}

vec3 palette(float t) {
    return 0.5 + 0.5*cos(6.28318*(t + vec3(0.0, 0.33, 0.67)));
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (2.0*fragCoord - iResolution.xy) / iResolution.y;
    vec2 p = CENTER + uv*ZOOM;

    vec2 m = vec2(0.0);
    if (iMouse.x > 0.0 || iMouse.y > 0.0)
        m = (2.0*iMouse.xy - iResolution.xy) / iResolution.y * 1.5;

    vec2 z, c;
#if MODE == 0
    z = p; c = m;
#else
    z = m; c = p;
#endif

    float dlt = dot(z, z) - 1.0;                          // exact enough at the start (|z| not near 1 to 1e-7)
    float trap = abs(dlt);
    float tN = mod(iTime*SPEED, 39.0);                    // continuous step counter for INTERIOR 1
    int   N  = int(tN);                                   // blend the values after steps N+1 and N+2
    float fr = tN - float(N);
    float dltA = dlt, dltB = dlt;
    int i;
    for (i = 0; i < MAX_ITER; i++) {
        vec2 w = w_of(z);
        float y2 = z.y*z.y;
        dlt = 4.0*y2*dlt + 2.0*dot(c, w) + dot(c, c);     // exact recursion of the defect
        z = w + c;
        float r2 = 1.0 + dlt;                             // the radius the exact Delta dictates
        if (r2 > 0.0) z *= sqrt(r2 / max(dot(z, z), 1e-30));
        trap = min(trap, abs(dlt));
        if (i == N)     dltA = dlt;                       // after step N+1
        if (i == N + 1) dltB = dlt;                       // after step N+2
        if (dlt > BAILOUT*BAILOUT - 1.0) break;
    }

    vec3 col;
    if (i < MAX_ITER) {
        float r2 = 1.0 + dlt;
        float sn = float(i) + 1.0 - log2(0.5*log(r2) / log(BAILOUT));
        col = palette(0.15*sqrt(max(sn, 0.0)) + 0.55);
        col *= 0.6 + 0.4*exp(-0.02*sn);
    } else {
#if INTERIOR == 0
        col = vec3(0.02, 0.02, 0.04) + 0.6*palette(2.0*trap + 0.1)*exp(-3.0*trap);
#else
        float lA = log(max(abs(dltA), 1e-30)) / log(10.0);  // log10 |Delta| after N+1 steps, typically -30 .. 0
        float lB = log(max(abs(dltB), 1e-30)) / log(10.0);  // ... after N+2 steps
        float l  = mix(lA, lB, fr);                          // linear in time between the two integer step counts
        col = 0.15 + 0.7*palette(-0.04*l + 0.2);
#endif
    }

    fragColor = vec4(col, 1.0);
}
