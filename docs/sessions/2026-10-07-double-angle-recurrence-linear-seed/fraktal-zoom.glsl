// fraktal-zoom.glsl -- fraktal-robust.glsl with an interactive view. Controls:
//     drag          set the offset of c, as in fraktal-robust.glsl: c = C + 1.5 * (mouse in screen units)
//     A + drag      pan (the point under the cursor follows it)
//     S + drag      zoom around the clicked point, drag up = in
//     R             reset view and offset
//     H             hide / show the readout (top left): c = C + offset, view centre z, half-height h, and with
//                   VORTEX 1 also u = mu = |lambda| - 1. To keep a setting (VORTEX 0), copy c into C and press R;
//                   z and h go into INIT_CENTER and INIT_SCALE.
//     With VORTEX 1 (Image tab) c is animated along the focus family, the view follows the focus, and plain
//     horizontal drag shifts x*; see the comment at VORTEX.
// Click into the canvas first so that it receives the keys.
//
// Shadertoy has no mouse-wheel input (iMouse only reports the left button), and the Image pass keeps no state
// between frames, so the state lives in Buffer A: pixel (0,0) the view (centre, log2 of the half-height),
// pixel (1,0) the mouse position in the previous frame, pixel (2,0) the offset of c (xy) and the H toggle (z). The offset is stored so
// that it stays put while panning or zooming.
//
// Setup in Shadertoy: add a "Buffer A" tab and paste the BUFFER A part into it, with
//     Buffer A: iChannel0 = Buffer A (itself), iChannel1 = Keyboard;
//     Image:    iChannel0 = Buffer A.
// float32 limits the useful depth: below a half-height of about 1e-4 a pixel is smaller than the float spacing
// near |z| = 1, so the view is clamped there.

// ============================== BUFFER A ==============================
#define INIT_CENTER vec2(0.0, 0.0)
#define INIT_SCALE  1.6                                   // half-height of the view
#define Z_MIN -13.3                                       // log2 of the smallest half-height, 1e-4 (float32 pixels)
#define Z_MAX 3.0                                         // log2 of the largest

const int KEY_A = 65, KEY_H = 72, KEY_R = 82, KEY_S = 83;

float key(int k) { return texelFetch(iChannel1, ivec2(k, 0), 0).x; }

void mainImage(out vec4 o, in vec2 fragCoord) {
    ivec2 px = ivec2(fragCoord);
    if (px.y != 0 || px.x > 2) { o = vec4(0.0); return; }
    vec4 view = texelFetch(iChannel0, ivec2(0, 0), 0);   // xy centre, z log2(half-height)
    vec4 drag = texelFetch(iChannel0, ivec2(1, 0), 0);   // xy mouse in the previous frame, z = 1 while dragging
    vec4 coff = texelFetch(iChannel0, ivec2(2, 0), 0);   // xy offset of c, z = 1 hides the readout
    if (iFrame == 0 || key(KEY_R) > 0.5) {
        view = vec4(INIT_CENTER, log2(INIT_SCALE), 0.0);
        drag = vec4(0.0);
        coff = vec4(0.0);
    }
    float scale = exp2(view.z);
    if (iMouse.z > 0.0) {                                 // button held
        vec2 d = (drag.z > 0.5) ? iMouse.xy - drag.xy : vec2(0.0);
        if (key(KEY_A) > 0.5) {                           // pan
            view.xy -= 2.0*d / iResolution.y * scale;
        } else if (key(KEY_S) > 0.5) {                    // zoom keeping the clicked point fixed
            vec2 anchor = view.xy + (2.0*abs(iMouse.zw) - iResolution.xy) / iResolution.y * scale;
            float dz = clamp(view.z - 3.0*d.y / iResolution.y, Z_MIN, Z_MAX) - view.z;
            view.xy = anchor + (view.xy - anchor) * exp2(dz);
            view.z += dz;
        } else {                                          // offset of c from the absolute mouse position
            coff.xy = (2.0*iMouse.xy - iResolution.xy) / iResolution.y * 1.5;
        }
        drag = vec4(iMouse.xy, 1.0, 0.0);
    } else {
        drag.z = 0.0;
    }
    coff.z = texelFetch(iChannel1, ivec2(KEY_H, 2), 0).x; // row 2 of the keyboard texture: toggle state
    o = (px.x == 0) ? view : (px.x == 1) ? drag : coff;
}

// ============================== IMAGE ==============================
// z -> z^2 - (|z|^2 - 1) + C with the defect Delta = |z|^2 - 1 carried exactly (see fraktal-robust.glsl).
// C = 0 is the doubling step of the session; the recurrence itself lives in the thin strip |Im z| < |x| / 2^N
// next to the real axis, where z_N ~ exp(i 2^N Re z Im z).

#define C vec2(0.0, 0.0)                                  // base value of c; plain drag adds an offset
#define INTERIOR 2                                        // 0: orbit trap min|Delta|, 1: log10|Delta| after N steps,
                                                          // 2: angle and log distance about the focus (VORTEX 1)

// VORTEX 1: c follows the focus family c = (x* - 1 + 2y*^2, y*(1 - 2x*)), which makes z* = (x*, y*) a fixed point
// with eigenvalues of modulus |lambda| = sqrt(8) y*; the view is centred on z*, and mu = |lambda| - 1 sweeps
// through the Neimark-Sacker bifurcation at mu = 0: attracting focus (mu < 0), attracting invariant curve
// (0 < mu < ~0.069), escape with a spiral (beyond; Jan's vortex c = (-0.95, 0.566667) has mu = 0.080).
// x* = cos(theta0) sets the rotation per step at the birth; plain horizontal drag shifts x* (README result 23).
// Strong resonances, where the standard theory does not apply: x* = 0 (1:4), x* = -1/2 (1:3).
#define VORTEX 1
#define VORTEX_X -0.241788                                // theta0 = 104 degrees
#define MU_MIN -0.06
#define MU_MAX 0.085
#define PERIOD 40.0                                       // seconds for one sweep MU_MIN -> MU_MAX -> MU_MIN
#define VSCALE 0.25                                       // view scale relative to the non-vortex view
#define NV 120                                            // INTERIOR 2: colour by z after NV steps
#define MAX_ITER 300
#define BAILOUT 64.0
#define SPEED 1.0                                         // INTERIOR 1: steps per second

vec2 w_of(vec2 z) {                                       // z^2 - (|z|^2 - 1)
    return vec2(1.0 - 2.0*z.y*z.y, 2.0*z.x*z.y);
}

vec3 palette(float t) {
    return 0.5 + 0.5*cos(6.28318*(t + vec3(0.0, 0.33, 0.67)));
}

// ---- readout: 3x5 bitmap font, each glyph 15 bits, rows top to bottom ----
const int G_DIGIT[10] = int[10](31599, 11415, 29671, 29647, 23497, 31183, 31215, 29257, 31727, 31695);
const int G_MINUS = 448, G_DOT = 2, G_C = 3879, G_Z = 29351, G_H = 18925, G_U = 2927, G_EQ = 3640, G_BLANK = 0;
const float P10[7] = float[7](1.0, 10.0, 100.0, 1000.0, 1e4, 1e5, 1e6);

float glyph(int g, ivec2 q) {                             // q = (column, row from the top)
    if (q.x < 0 || q.x > 2 || q.y < 0 || q.y > 4) return 0.0;
    return float((g >> (14 - q.y*3 - q.x)) & 1);
}

int numberChar(float v, int k) {                          // "-dd.dddddd", sign next to the first digit
    float a = abs(v) + 5e-7;
    int sgn = v < 0.0 ? G_MINUS : G_BLANK;
    if (k == 0) return a >= 10.0 ? sgn : G_BLANK;
    if (k == 1) return a >= 10.0 ? G_DIGIT[int(a / 10.0) % 10] : sgn;
    if (k == 2) return G_DIGIT[int(a) % 10];
    if (k == 3) return G_DOT;
    return G_DIGIT[int(mod(floor(a * P10[k - 3]), 10.0))];
}

int lineChar(int line, int col, vec2 c, vec2 centre, float h, float mu) {   // "c= re im", "z= re im", "h=", "u= mu"
    if (col == 0) return line == 0 ? G_C : line == 1 ? G_Z : line == 2 ? G_H : G_U;
    if (col == 1) return G_EQ;
    vec2 v = line == 0 ? c : line == 1 ? centre : vec2(line == 2 ? h : mu, 0.0);
    if (col >= 2 && col < 12) return numberChar(v.x, col - 2);
    if (line < 2 && col >= 13 && col < 23) return numberChar(v.y, col - 13);
    return G_BLANK;
}

vec3 readout(vec3 col, vec2 fragCoord, vec2 c, vec2 centre, float h, float mu, int nlines) {
    float S = max(2.0, floor(iResolution.y / 160.0));      // screen pixels per font pixel
    vec2 p = vec2(fragCoord.x - 8.0, iResolution.y - 8.0 - fragCoord.y) / S;
    if (p.x < -1.0 || p.x > 93.0 || p.y < -1.0 || p.y > float(7*nlines - 1)) return col;
    col *= 0.35;                                          // dark box behind the text
    int ch = int(floor(p.x / 4.0)), line = int(floor(p.y / 7.0));
    if (p.x < 0.0 || p.y < 0.0 || line >= nlines) return col;
    ivec2 q = ivec2(floor(p)) - ivec2(4*ch, 7*line);
    return mix(col, vec3(1.0), glyph(lineChar(line, ch, c, centre, h, mu), q));
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec4 view = texelFetch(iChannel0, ivec2(0, 0), 0);
    vec2 uv = (2.0*fragCoord - iResolution.xy) / iResolution.y;
    vec4 coff = texelFetch(iChannel0, ivec2(2, 0), 0);
#if VORTEX
    float xs = clamp(VORTEX_X + 0.25*coff.x, -0.93, 0.93);  // |x*| < 0.93 keeps the fixed point a focus
    float mu = MU_MIN + (MU_MAX - MU_MIN)*(0.5 - 0.5*cos(6.28318*iTime/PERIOD));
    float ys = (1.0 + mu)/sqrt(8.0);
    vec2 zc = vec2(xs, ys);
    vec2 c = vec2(xs - 1.0 + 2.0*ys*ys, ys*(1.0 - 2.0*xs));
    float vs = VSCALE;
#else
    float mu = 0.0;
    vec2 zc = vec2(0.0);
    vec2 c = C + coff.xy;                                 // C plus the offset set by plain drag
    float vs = 1.0;
#endif
    vec2 z = zc + (view.xy + uv*exp2(view.z))*vs;
    vec2 zv = z;

    float dlt = dot(z, z) - 1.0;
    float trap = abs(dlt);
    float tN = mod(iTime*SPEED, 39.0);
    int   N  = int(tN);
    float fr = tN - float(N);
    float dltA = dlt, dltB = dlt;
    int i;
    for (i = 0; i < MAX_ITER; i++) {
        vec2 w = w_of(z);
        dlt = 4.0*z.y*z.y*dlt + 2.0*dot(c, w) + dot(c, c);   // exact recursion of the defect
        z = w + c;
        float r2 = 1.0 + dlt;
        if (r2 > 0.0) z *= sqrt(r2 / max(dot(z, z), 1e-30));
        trap = min(trap, abs(dlt));
        if (i == N)     dltA = dlt;
        if (i == N + 1) dltB = dlt;
        if (i == NV - 1) zv = z;
        if (dlt > BAILOUT*BAILOUT - 1.0) break;
    }

    vec3 col;
    if (i < MAX_ITER) {
        float sn = float(i) + 1.0 - log2(0.5*log(1.0 + dlt) / log(BAILOUT));
        col = palette(0.15*sqrt(max(sn, 0.0)) + 0.55);
        col *= 0.6 + 0.4*exp(-0.02*sn);
    } else {
#if INTERIOR == 0
        col = vec3(0.02, 0.02, 0.04) + 0.6*palette(2.0*trap + 0.1)*exp(-3.0*trap);
#elif INTERIOR == 1
        float lA = log(max(abs(dltA), 1e-30)) / log(10.0);
        float lB = log(max(abs(dltB), 1e-30)) / log(10.0);
        col = 0.15 + 0.7*palette(-0.04*mix(lA, lB, fr) + 0.2);
#else
        vec2 d = zv - zc;                                 // level sets of angle + log distance: log spirals
        float a = atan(d.y, d.x) / 6.28318;
        float l = log(max(length(d), 1e-30)) / log(10.0);
        col = 0.15 + 0.7*palette(a + 0.25*l);
#endif
    }
    if (coff.z < 0.5) col = readout(col, fragCoord, c, zc + view.xy*vs, exp2(view.z)*vs, mu, VORTEX == 1 ? 4 : 3);
    fragColor = vec4(col, 1.0);
}
