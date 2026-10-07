// Escape-time fraktál pro  f(z) = z^2 - (|z|^2 - 1) + c
// Rozepsáno pro z = x + iy:  Re f = 1 - 2y^2 + Re c,  Im f = 2xy + Im c
//
// Myš (klik/tah): nastavuje druhý parametr (c v MODE 0, z0 v MODE 1).
// Bez kliknutí je c = 0, tedy přesně zadaná rovnice.

#define MODE 0            // 0 = z0 = pixel, c = myš (Julia typ)
                          // 1 = c = pixel, z0 = myš (Mandelbrot typ)
#define MAX_ITER 300
#define BAILOUT 64.0
#define CENTER vec2(0.0, 0.0)
#define ZOOM 1.6          // polovina výšky viditelné oblasti
#define ANIMATE 0         // 1 = pomalý zoom do CENTER

vec2 f(vec2 z, vec2 c) {
    float r2 = dot(z, z);                                  // |z|^2 (reálné)
    vec2 z2 = vec2(z.x*z.x - z.y*z.y, 2.0*z.x*z.y);        // z^2
    return z2 - vec2(r2 - 1.0, 0.0) + c;                   // z^2 - (|z|^2 - 1) + c
}

vec3 palette(float t) {
    return 0.5 + 0.5*cos(6.28318*(t + vec3(0.0, 0.33, 0.67)));
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = (2.0*fragCoord - iResolution.xy) / iResolution.y;

    float zoom = ZOOM;
#if ANIMATE
    zoom *= exp(-0.15*iTime);
#endif
    vec2 p = CENTER + uv*zoom;

    // parametr z myši (iMouse.xy si drží poslední pozici po kliknutí)
    vec2 m = vec2(0.0);
    if (iMouse.x > 0.0 || iMouse.y > 0.0)
        m = (2.0*iMouse.xy - iResolution.xy) / iResolution.y * 1.5;

    vec2 z, c;
#if MODE == 0
    z = p; c = m;
#else
    z = m; c = p;
#endif

    float trap = 1e9;     // orbit trap: min | |z|^2 - 1 |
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
        // hladké obarvení (předpokládá zhruba kvadratický únik)
        float sn = float(i) + 1.0 - log2(0.5*log(r2) / log(BAILOUT));
        col = palette(0.15*sqrt(max(sn, 0.0)) + 0.55);
        col *= 0.6 + 0.4*exp(-0.02*sn);
    } else {
        // vnitřek: obarvení podle orbit trapu
        col = vec3(0.02, 0.02, 0.04) + 0.6*palette(2.0*trap + 0.1)*exp(-3.0*trap);
    }

    fragColor = vec4(col, 1.0);
}
