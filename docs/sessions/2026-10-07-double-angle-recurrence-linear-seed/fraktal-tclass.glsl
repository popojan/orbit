// fraktal-tclass.glsl -- Julia sets of the maps T_h(z) = h(-z/2) (h(z/2) - h(-z/2)) + 1 (Jan's class of formulas).
//
// T maps the recurrence polynomial h_m to h_(m+1), and sin + cos to itself, so iterating T_(h_(m-1)) = h_m as a
// dynamical map of the plane walks through polynomials of degree 1, 2, 3, 6, 11, 22, ... whose Julia sets converge
// to the Julia set of the entire function sin z + cos z = sqrt2 sin(z + pi/4).
// h_m(z) is evaluated by the pair recurrence with s and c complex: seed (s, c) = (z/2^(m-1), 1), then m-1 steps
// (s, c) -> (2 s c, 1 - 2 s^2) with complex products, h_m = s + c. No conjugate: the pair map is holomorphic on C^2.
//
// The level m runs from M_FIRST to M_LAST and then shows sin + cos (m = M_LAST + 1), SECONDS per level, colours blended
// between consecutive levels. Mouse: drag pans (absolute position, like fraktal.glsl), no state needed.
// Colours: basin of the attracting fixed point (near 1.2587 for large m) by the speed of convergence, escaping points
// (|z| > 1e6 or |Im z| > 40) by escape time, dark.

#define M_FIRST 2
#define M_LAST 9
#define SECONDS 4.0
#define MAX_ITER 160
#define CENTER vec2(0.0, 0.0)
#define ZOOM 3.2

vec2 cmul(vec2 a, vec2 b) { return vec2(a.x*b.x - a.y*b.y, a.x*b.y + a.y*b.x); }
vec2 csin(vec2 z) { return vec2(sin(z.x)*cosh(z.y), cos(z.x)*sinh(z.y)); }
vec2 ccos(vec2 z) { return vec2(cos(z.x)*cosh(z.y), -sin(z.x)*sinh(z.y)); }

vec2 hMap(vec2 z, int m) {
    if (m > M_LAST) return csin(z) + ccos(z);              // the fixed point of T
    vec2 s = z / exp2(float(m - 1)), c = vec2(1.0, 0.0);
    for (int k = 1; k < 16; k++) {
        if (k >= m) break;
        vec2 sn = 2.0*cmul(s, c);
        c = vec2(1.0, 0.0) - 2.0*cmul(s, s);
        s = sn;
    }
    return s + c;
}

vec3 palette(float t) { return 0.5 + 0.5*cos(6.28318*(t + vec3(0.0, 0.33, 0.67))); }

vec3 shade(vec2 z0, int m) {
    vec2 z = z0, zp = z0;
    for (int i = 0; i < MAX_ITER; i++) {
        z = hMap(z, m);
        if (abs(z.y) > 40.0 || dot(z, z) > 1e12 || isnan(z.x)) {
            float t = float(i) / float(MAX_ITER);
            return vec3(0.05, 0.03, 0.08) + 0.5*palette(0.62 + 2.5*sqrt(t)) * (0.25 + 0.75*exp(-6.0*t));
        }
        if (dot(z - zp, z - zp) < 1e-10) {
            float t = log(1.0 + float(i)) / log(float(MAX_ITER));
            float a = atan(z0.y - z.y, z0.x - z.x) / 6.28318;   // angle of the start seen from the limit point
            return 0.25 + 0.6*palette(0.08 + 0.9*t + 0.08*a);
        }
        zp = z;
    }
    return vec3(0.9);                                       // undecided within MAX_ITER
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (2.0*fragCoord - iResolution.xy) / iResolution.y;
    vec2 pan = (iMouse.z > 0.0 || iMouse.x > 0.0) ? (2.0*iMouse.xy - iResolution.xy) / iResolution.y * ZOOM : vec2(0.0);
    vec2 z0 = CENTER - pan + uv*ZOOM;

    float levels = float(M_LAST - M_FIRST + 2);             // M_FIRST .. M_LAST, then sin + cos
    float tl = mod(iTime / SECONDS, levels);
    int k = int(tl);
    float fr = smoothstep(0.75, 1.0, fract(tl));           // hold, then blend into the next level
    int mA = M_FIRST + k, mB = M_FIRST + (k + 1) % int(levels);
    vec3 col = mix(shade(z0, mA), shade(z0, mB), fr);
    fragColor = vec4(col, 1.0);
}
