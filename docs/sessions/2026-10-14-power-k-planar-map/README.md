# The planar map $z\mapsto z^k-(|z|^2-1)$ for general integer $k$

**Date:** 2026-10-14
**Parent:** [`2026-10-07-double-angle-recurrence-linear-seed`](../2026-10-07-double-angle-recurrence-linear-seed/README.md), results 17–23 (the case $k=2$ as a planar dynamical system).
**Question (Jan):** consider $F_k(z)=z^k-(z\bar z-1)$ for arbitrary natural, possibly integer, $k$.

Notation: $z=re^{i\theta}$, $\Delta=|z|^2-1=r^2-1$ (the defect), $F_k(z)=z^k-\Delta$, and in the parameter family $f_{k,c}(z)=z^k-|z|^2+c$ (shader convention, $c=1$ is $F_k$).

## Gate check (before any computation)

What made $k=2$ special in the parent session, and what survives the generalisation:

1. **Trigonometric channel.** At $k=2$ the step is the double-angle formula $(s,c)\mapsto(2sc,\,1-2s^2)$, and the coefficient $-1$ in front of $\Delta$ is what makes the seed's defect die: the general correction $z^k+h\Delta$ has transverse multiplier $k+2h$ at the fixed point $1$, which vanishes for $h=-k/2$. At $k=2$, $-1=-k/2$; for $k\ge3$ Jan's $-1$ keeps the cosmetic part and drops the load-bearing one. For $k\ge3$, $z^k-\Delta$ is no classical multiple-angle formula either (the Chebyshev triple angle $(4c^3-3c,\,3s-4s^3)$ is $z^3+3\bar z\Delta$). Expectation: the trigonometric channel does not generalise usefully (H6, H7 below check this rather than assume it).
2. **Dynamical channel.** The pictures, the invariant disk, the neutral circle, the critical line, the escape statistics. This is the channel in which "general $k$" is a natural question (as Multibrot generalises Mandelbrot), so the session works mainly here.
3. **Literature sanity.** Non-holomorphic power maps with escape-time pictures (tricorn/multicorn $\bar z^k+c$, burning ship) are a known genre; this particular family is probably not named anywhere. The exact facts below are elementary (Jensen's formula, AM–GM); their value is the clean $|k|\le2$ / $|k|\ge3$ dichotomy, not novelty.
4. **Red flag.** Risk of producing "Multibrot with a twist" pictures without content. Mitigation: every picture is tied to an exact statement (H1–H5) or to a pre-registered measurement.

## Derivations by hand (before the runs)

**Defect recursion.** With $F=z^k-\Delta$ and $\Delta$ real, $|F|^2=r^{2k}-2\Delta r^k\cos k\theta+\Delta^2$, so

$$\Delta'=\Delta\,g_k,\qquad g_k(r,\theta)=\sum_{j=1}^{k-1}r^{2j}+r^2-2r^k\cos k\theta\qquad(k\ge1).$$

$k=2$: $g_2=2r^2-2r^2\cos2\theta=4y^2$, the parent's identity. For $k\ge3$ the sum contains the distinct terms $r^2$ and $r^{2k-2}$, and $r^2+r^{2k-2}\ge2r^k$ (AM–GM), so $g_k\ge r^2$.

**Radial multiplier on the circle.** $\Delta'\approx\Delta\,(k-2\cos k\theta)$ for any integer $k$ (from $|z^k|^2=(1+\Delta)^k$). Its mean logarithm over the circle, by Jensen's formula ($k-2\cos\varphi=|w^2-kw+1|$ on $|w|=1$, roots $\varepsilon_k^{\pm1}$), is

$$\lambda_k=\frac1{2\pi}\int_0^{2\pi}\log|k-2\cos\varphi|\,d\varphi=\begin{cases}0,&|k|\le2,\\ \operatorname{arccosh}(|k|/2)=\log\varepsilon_k,\ \ \varepsilon_k=\tfrac{|k|+\sqrt{k^2-4}}2,&|k|\ge3.\end{cases}$$

($\varepsilon_3=\varphi^2$, $\varepsilon_4=2+\sqrt3$, $\varepsilon_6=3+2\sqrt2$: the norm-one units of trace $|k|$, simply because $w^2-kw+1$ is their minimal polynomial; not a Pell connection.) The multiplier vanishes somewhere on the circle exactly when $|k|\le2$.

**Jacobian.** $\partial_zF=kz^{k-1}-\bar z$, $\partial_{\bar z}F=-z$, so $\det DF=|\partial_zF|^2-|\partial_{\bar z}F|^2=k\,r^k\,(k\,r^{k-2}-2\cos k\theta)$. Critical set: $z=0$ and the curve $r^{k-2}=\tfrac2k\cos k\theta$, a $k$-petal rose with tips at radius $(2/k)^{1/(k-2)}$ on the rays $\theta=2\pi j/k$; $\det<0$ inside the petals. At $k=2$ the curve degenerates to $\cos2\theta=1$, the real axis (parent: $\det=8y^2$). On the circle, $\det=k\,(k-2\cos k\theta)$ = tangential × transverse multiplier.

**Symmetry.** $F_k(\omega z)=F_k(z)$ for $\omega^k=1$ and $F_k(\bar z)=\overline{F_k(z)}$: the escape time is invariant under the dihedral group $D_k$ (order $2k$). $k=2$: both mirror symmetries, as in the parent.

**Fixed point 1.** $F_k(1)=1$, $F_k(0)=1$. Near $1$: $DF=\mathrm{diag}(k-2,\,k)$ in the (real, imaginary) directions. $k=2$: superattracting transversally; $k=3$: neutral, on the real axis $F_3(x)-x=(x-1)^2(x+1)$, parabolic; $k\ge4$: repelling. At a real point the imaginary direction has multiplier $kx^{k-1}$.

**Trigonometric use.** Seed $z_0=1+it$, $t=x/k^m$, $m$ steps. With $z=e^{\rho+i\theta}$, to first order in $\rho$: $\theta'=k\theta+2\rho\sin k\theta$, $\rho'=\rho\,(k-2\cos k\theta)$. Leading order in $x$, $\rho_j\approx(k-2)^jt^2/2$ and the phase error $e_j=\theta_j-k^jt$ obeys $e_{j+1}=ke_j+(k-2)^jk^{j+1}t^3$, $e_0=-t^3/3$, so

$$\theta_m-x\approx x^3k^{-2m}\Big[-\tfrac13+\sum_{j=0}^{m-1}(k-2)^j\Big],\qquad \ln|z_m|\approx\tfrac{x^2}2\,(k-2)^m k^{-2m}\ (k\ge3).$$

$k=2$: $\tfrac23x^3/4^m$ with $m$ steps, i.e. the parent's $\tfrac83x^3/4^{m}$ with $m$ levels ($=m-1$ steps). $k=3$: $x^3(m-\tfrac13)/9^m$. For the corrected family $z^k-\tfrac k2\Delta$: $\rho'=2k\sin^2(k\theta/2)\,\rho$, defect dies, $\theta_m-x\approx x^3k^{-2m}(\tfrac k2-\tfrac13)$.

## Hypotheses

| # | Hypothesis (written before the runs) | Status |
|---|---|---|
| H1 | *(exact)* $\Delta'=\Delta g_k$ with $g_k$ as above for all $k\ge1$; $g_k\ge r^2$ for $k\ge3$. Hence for $k\ge2$ the closed unit disk and the exterior are both forward invariant, and for $k\ge3$ **every** exterior point escapes ($\Delta'\ge\Delta+\Delta^2$): the bounded set of $F_k$ is exactly the closed unit disk, unlike $k=2$ (measure-zero exterior web). Numerically: 0 non-escaping exterior grid points within 500 steps for $k=3..6$ with $\Delta>0.05$. Caveat derived before the run: at $k=3$ the fixed point $1$ is parabolic, $x\mapsto x+(x-1)^2(x+1)$, so on the real axis just outside, and on the rays $\theta=2\pi j/3$ that map onto it, escape from $1+\varepsilon$ takes $\approx1/(2\varepsilon)$ steps: the slowest exterior escapes at $k=3$ sit there. | 🤔 |
| H2 | *(exact)* $\lambda_k$ as above (0 for $\lvert k\rvert\le2$, $\operatorname{arccosh}(\lvert k\rvert/2)$ otherwise), checked by quadrature for $k=-6..6$; $\det DF$ and the rose-shaped critical set as above; $D_k$ symmetry of the escape time (pixelwise on a symmetric grid). | 🤔 |
| H3 | *(escape law, $k\ge3$)* Starting at defect $\Delta_0$ at a random angle, escape is ballistic, not diffusive: the median escape time grows linearly in $L=\ln(1/\Delta_0)$ with slope $1/\lambda_k$ within 5 % ($k=3$: 1.039, $k=4$: 0.759, $k=5$: 0.638), measured for $10^{-12}\le\Delta_0\le10^{-2}$; contrast the parent's $(L/\sigma)^2$ at $k=2$. | 🤔 |
| H4 | *(interior, $k\ge3$)* The circle repels on average, so no interior orbit with positive-area basin accumulates on the circle; the real fixed points inside are not planar attractors ($k=3$: $1$ is attracting only along the real segment; $k=4$: the real fixed point $u\approx0.75488$, root of $u^3+u^2=1$, is a saddle with multipliers $4u^3-2u\approx0.21$ and $4u^3\approx1.72$). What the interior attractor is (cycle, invariant curve, chaotic set) is **not predicted**. | ⏸️ open |
| H5 | *(floating point)* The parent's disk speckle (float32 at $c=0$, 300 steps: 75 % of interior "escapes") was forced by the neutral circle. For $k=3,4,5$ the interior escape fraction in plain float32 at 300 steps is below 1 %. | 🤔 |
| H6 | *(trigonometric use)* $\lvert z_m-e^{ix}\rvert$ for seed $1+ix/k^m$ follows the formulas above to leading order: phase error ratio measured/predicted $\to1$ as $m$ grows at fixed small $x$ ($x=0.5$), for $k=2,3,4,5$; for $k\ge3$ the radial error $\tfrac{x^2}2(k-2)^mk^{-2m}$ dominates the total error. | 🤔 |
| H7 | *(corrected family)* $z^k-\tfrac k2\Delta$ kills the defect (radial error super-exponentially small in $m$), phase error $x^3k^{-2m}(\tfrac k2-\tfrac13)$; per bit of angle resolution ($\log_2$ of $x/t$) this is no better than $k=2$: error $\propto t^2$ in both. No computational gain from $k\ge3$. | 🤔 |
| H8 | *(small and negative $k$)* $k=0$: $F_0=2-\lvert z\rvert^2$ is real-valued, then $x\mapsto2-x^2$ (via $x=2\cos\varphi$ conjugate to $\varphi\mapsto2\varphi+\pi$, chaotic on $[-2,2]$); the bounded set is exactly the closed disk of radius 2. $k=1$: the circle is pointwise fixed, normally attracting on the open right half minus $z=1$ ($\lvert1-2\cos\theta\rvert<1$), sign of $\Delta$ not preserved inside $\lvert z-1\rvert<1$. $k\le-1$: pole at $0$; for $k\le-3$ the multiplier $k-2\cos k\theta<0$ swaps sides near the circle; no further prediction. | 🤔 |

## Results

*(to be written after the runs)*
