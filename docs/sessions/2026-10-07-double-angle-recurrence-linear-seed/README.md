# Double-angle recurrence for $\sin(x+\pi/4)$ from a linear seed: Euler's §138 with a renormalised cosine step

**Date:** 2026-10-07
**Question (Jan):** a recurrence that approximates $(\cos x+\sin x)/\sqrt2$ by a polynomial with $\sqrt2$ in its coefficients. Is it one of the classical methods? Is the approximation any good?
**Submitted code** (name replaced, it was accidental): seed $x+\sqrt2/2$, step $\sqrt2\,[g(-x/2)(g(x/2)-g(-x/2))+\tfrac12]$, evaluated at $x/\sqrt2$ and plotted against $(\cos x+\sin x)/\sqrt2$ on $[-3,3]$ with $m=4$ levels.

## The recurrence, renamed and unscaled

$$\sigma(x):=\sin\!\left(x+\tfrac{\pi}{4}\right)=\frac{\sin x+\cos x}{\sqrt2},$$

the projection of $(\cos x,\sin x)$ onto the diagonal $(1,1)/\sqrt2$ ("diagonal sine"). The $1/\sqrt2$ pre-scaling of the argument in the submitted code is a change of variable; in the variable $x$ of $\sigma$ the recurrence reads

```mathematica
diagSin[x_] := (Sin[x] + Cos[x])/Sqrt[2];
diagSinDoubling[x_, 1] := (1 + x)/Sqrt[2];
diagSinDoubling[x_, k_] := Sqrt[2] (diagSinDoubling[-x/2, k - 1] (diagSinDoubling[x/2, k - 1] - diagSinDoubling[-x/2, k - 1]) + 1/2);
```

and `diagSinDoubling[x, m]` is the submitted approximant of $\sigma(x)$ (equivalence checked as A2 below). The seed is the tangent line of $\sigma$ at $0$: $\sigma(0)=1/\sqrt2$, $\sigma'(0)=1/\sqrt2$.

## Reading of the recurrence (derived by hand before the runs)

1. **Self-dual phase.** $\sigma(-x)=\sin(\pi/4-x)=\cos(x+\pi/4)$, so $\sigma$ and its reflection are the quadrature pair of the angle $x+\pi/4$. The identity $\sin(\varphi-x)=\cos(x+\varphi)$ forces $\varphi=\pi/4 \pmod{\pi/2}$: this is the only phase at which one function and its reflection carry both $\sin$ and $\cos$, and it is why a *single-function* recurrence is possible. The $\sqrt2$ is the price of that phase, nothing else.
2. **The step is the double-angle formula.** With $s=(\sigma(x)-\sigma(-x))/\sqrt2=\sin x$ and $c=(\sigma(x)+\sigma(-x))/\sqrt2=\cos x$, the step $\sigma(x)=\sqrt2[\sigma(-x/2)(\sigma(x/2)-\sigma(-x/2))+\tfrac12]$ together with its mirror image is
$$(s,c)\ \longmapsto\ (2sc,\ 1-2s^2),$$
i.e. $\sin2t=2\sin t\cos t$ and $\cos2t=1-2\sin^2t$. In complex form $z=c+is$: $z\mapsto 1+2i\,\mathrm{Im}(z)\,z = z^2-(|z|^2-1)$, which is squaring on the unit circle plus a correction that is first order in the radial defect.
3. **The seed is the small-angle approximation.** $(1+x)/\sqrt2$ in pair coordinates is $(s,c)=(x,1)$: $\sin t\approx t$, $\cos t\approx1$. So `diagSinDoubling[x, m]` = seed at $t=x/2^{m-1}$, then $m-1$ exact doublings. All error comes from the seed; the doublings only propagate it.

## Classical placement

- **Euler, *Introductio in analysin infinitorum* (1748), Ch. VIII §138.** Euler takes $z$ infinitely small, $j$ infinitely large with $jz=v$, sets $\sin z=v/j$, $\cos z=1$ and substitutes into de Moivre: $\cos v=\tfrac12[(1+v\sqrt{-1}/j)^j+(1-v\sqrt{-1}/j)^j]$. That is exactly the seed $(t,1)$ of item 3. With $j=2^{m-1}$ the $j$-th power is $m-1$ squarings $z\mapsto z^2$, so Euler's construction is the submitted recurrence with the cosine step $c^2-s^2$ instead of $1-2s^2$. (Checked against Błaszczyk, arXiv:2304.01353, which quotes §138; and Sandifer, *How Euler Did It*, Aug 2007.)
- **Scaling and squaring.** For $e^A$: Moler–Van Loan (1978/2003). For the cosine: Serbin–Blalock, *SIAM J. Sci. Stat. Comput.* 1 (1980) 198–204, approximate $\cos(2^{-s}A)$ by a Taylor or Padé polynomial and apply $\cos2A=2\cos^2A-I$ $s$ times, and draw the analogy with scaling and squaring themselves. Higham–Smith, *Numer. Algorithms* 34 (2003); Hargreaves–Higham, *Numer. Algorithms* 40 (2005), intertwined $\sin$/$\cos$ recurrences; Al-Mohy–Higham–Relton, *SIAM J. Sci. Comput.* 37 (2015) A456–A487, which discusses the choice among the algebraically equivalent double-angle forms for stability. The submitted recurrence is this algorithm with the cheapest admissible seed (degree 1) and the pair $(\sin,\cos)$ packed into one function by the $\pi/4$ self-duality.
- **Half-angle direction.** Archimedes' polygon doubling, Ptolemy's chord table and Viète's product (which starts at $\cos\pi/4=\sqrt2/2$) run the same identity backwards, from $2t$ to $t$. A remark on lineage, not a connection.

**Verdict on "is it one of them":** yes. Scaling and squaring for the cosine with a linear seed, equivalently Euler's §138 with a renormalised cosine step. The single-function packaging via the self-dual phase is a neat wrinkle; I have not seen it written this way, but it is a change of variables, not a method.

## Hypotheses (written before the runs)

| | hypothesis | status |
|---|---|---|
| H1 | the step is an exact identity for $\sigma$: $\sigma(x)=\sqrt2[\sigma(-x/2)(\sigma(x/2)-\sigma(-x/2))+\tfrac12]$; the submitted code at $x/\sqrt2$ equals `diagSinDoubling[x, m]` | ✅ A1, A2 ($m\le5$) |
| H2 | pair form $(s,c)\mapsto(2sc,1-2s^2)$ with seed $(x/2^{m-1},1)$ and complex form $z\mapsto1+2i\,\mathrm{Im}(z)z$, $\sigma_m=\mathrm{Im}(e^{i\pi/4}z_{m-1})$, reproduce `diagSinDoubling` exactly | ✅ B1–B3 ($m\le6$) |
| H3 | $\sigma_m=(S_m+C_m)/\sqrt2$ with $S_m$ odd, $C_m$ even, $\deg=2^{m-1}$, all coefficients dyadic rationals; $\sqrt2$ only as the global factor. In the submitted variable $y=x/\sqrt2$ the coefficients alternate $\mathbb Q$ / $\mathbb Q\sqrt2$ by parity of the power | ✅ except the degree: ❌ $2^{m-1}$, it is $\lceil 2^m/3\rceil$ (result 2) |
| H4 | error law: $\sigma_m(x)-\sigma(x)=4^{2-m}\,\dfrac{x^3-x^4}{6\sqrt2}+O(x^5)$ for $m\ge3$. Mechanism: the cubic coefficient $-\alpha$ of $S$ obeys $\alpha\mapsto\alpha/4+1/8$ per doubling (fixed point $1/6$, contraction $1/4$), so $\alpha_m=\tfrac16(1-4^{2-m})$; the quartic coefficient of $C_m$ is slaved to it, $\tfrac1{24}-\tfrac{4^{2-m}}6$. Convergence is geometric with ratio $1/4$ per level, two bits per level | ✅ D ($m=2..7$), E ratios $\to4.00$; refined to the phase law of result 3 |
| H5 | on $[-3,3]$ with $m=4$ (degree 8) the max error is of order $10^{-1}$ and asymmetric in $x$; Taylor of degree 8 at $0$ does better ($\le 3^9/9!\approx0.054$) and a degree-8 Chebyshev interpolant does better by two or more orders. In the degree $d=2^{m-1}$ the error decays only like $d^{-2}$ | ✅ 0.527, 10× asymmetric; comparison redone at the true degree 6: Taylor only 1.4× better, Chebyshev 110× (result 4) |
| H6 | Euler's step $z\mapsto z^2$ (cosine via $c^2-s^2$) with the same seed converges with ratio $1/2$ per level, leading error $O(x^2\,2^{-m})$ from the radius $(1+t^2)^{2^{m-2}}$; the renormalised cosine step $1-2s^2$ is the whole gain from ratio $1/2$ to $1/4$ | ✅ F, ratios $\to2.01$, leading error $(x^2/2n)\sigma(x)$ |
| H7 | replacing the seed by $(t-t^3/6,\ 1-t^2/2)$ and keeping the step gives ratio $1/16$ per level, leading error $\propto x^5$: the standard scaling-and-squaring rule, error $\approx 2^{k}\times$ seed error at $x/2^k$ | ✅ F, ratios $\to16.01$, leading $-(4/5)x^5\sigma(-x)/16^m$ |
| H8 | *(added after runs 01–02, before run 03)* In floating point with a seed exact to rounding, after $s$ doublings the rounding error grows like $u\,2^s$ for the steps $c\leftarrow1-2s^2$ (submitted) and $c\leftarrow c^2-s^2$ (Euler), but like $u\,4^s$ for $c\leftarrow2c^2-1$ (Serbin–Blalock). Mechanism, exact algebra: the Pythagorean defect $\Delta=s^2+c^2-1$ obeys $\Delta'=4s^2\Delta$, $\Delta'=\Delta(2+\Delta)$, $\Delta'=4c^2\Delta$ respectively, so off-circle rounding errors are damped, doubled, or quadrupled per step, while phase errors double in all three. This would be the mechanism behind the open question closing Al-Mohy–Higham–Relton (2015): why $\cos2X=I-2\sin^2X$ beats $2\cos^2X-I$ in their Algorithm 6.2 | ✅ ordering and the $u\,4^s$, $u\,2^s$ laws; ❌ the yardstick for $1-2s^2$: its error does not grow at all, it stays at a few $u$ (result 6, better than predicted) |


### Follow-up hypotheses (written 2026-10-07 evening, after results 1–6, before runs 04–06)

Jan asked for the matrix test, for any advantage of the single-function form, and for what "not wasting the degree" means and whether a polynomial can cover several periods.

Refinement of the mechanism before testing. In the paper's algorithm the scaled matrix $X=2^{-s}A$ has norm up to $\theta\approx13$, so the first doubling is *not* a small-angle step for the largest eigenvalues. What the mechanism really says is component-wise: for an eigenvalue $\Lambda$ of $A$ the angles met during the doublings are $\Lambda/2^{s},\Lambda/2^{s-1},\dots,\Lambda/2$, and the radial multiplier $4\cos^2$ of the Serbin–Blalock step is $\approx4$ only while the angle is small, i.e. for about $s-\log_2|\Lambda|$ steps. So the excess error of $2C^2-I$ in that component is $\approx u\cdot\min\!\big(4^{s},(2^{s}/|\Lambda|)^2\big)\approx u\,(\|A\|/|\Lambda|)^2$, governed by the ratio of the norm to the *smallest* eigenvalue, while the floor common to all variants is the conditioning of $\cos$ at the largest eigenvalue, $\approx u\|A\|$. Non-normal matrices (large norm, small eigenvalues) are exactly where that ratio is large.

| | hypothesis | status |
|---|---|---|
| H9a | over-scaled regime (fixed $\|A\|=1$, $s$ extra doublings, seed exact to rounding), symmetric spread-spectrum $A$ and a non-normal $A$: cosine error $\approx4^s u$ for $2C^2-I$, $\approx2^su$ for $C^2-S^2$, flat for $I-2S^2$, as in the scalar test | ✅ all three matrices (result 7a) |
| H9b | eigencomponent diagnostic (symmetric $A$, $s=12$ over-scaled): the $2C^2-I$ error sits in the small-$|\lambda|$ eigencomponents and tracks the multiplier sum $\sum_j\prod_{i>j}4\cos^2(2^i\lambda/2^s)$ within a factor $\approx3$; the $I-2S^2$ component errors are $O(u)$; Euler's are uniform $\approx2^s u$ | ❌ as designed (M1's spectrum too narrow to discriminate); ✅ in trend after re-running on the log-spread matrix, ❌ the factor-3 claim (result 7b) |
| H9c | realistic regime ($\|X\|=1$, Taylor seed of degree 25, $A=2^kA_0$, $s=k$): (i) log-spread spectrum $\{2^{-i}\}_{i=0..7}$: $2C^2-I$ excess $\approx4^{\min(k,7)}u$, saturating; (ii) spectrum $\{\pm1\}$: no small-angle steps, no systematic ordering of the three variants; (iii) $I-2S^2$ sits at the conditioning floor $\approx\|A\|u$ in all cases and is never the worst; (iv) non-normal $A_0$ (triangular with small diagonal; $2\times2$ Jordan blocks): large $2C^2-I$ excess already at small $k$; when the nilpotent part makes $\|\cos A\|$ large the relative error may hide the effect | ✅ (i), (ii), (iv); ❌ (iii) "never the worst": for the $\pm1$ spectrum $I-2S^2$ *is* the worst, by 2–14× (result 7c) |
| H10 | the single-function form has no computational advantage and a numerical disadvantage: it stores $\sin$ as the difference $g(x)-g(-x)$ of two $O(1)$ numbers, so in floating point the injected phase error is $u$ instead of $u\,a_j$ and the rounding error grows like $2^s$ (as Euler's), against $O(u)$ for the pair form; the recursion as written, without memoisation, costs $3^{m-1}$ seed evaluations | ✅ (result 8) |
| H12 | *(added after Jan installed Octave, before run 10)* The authors' own code `cosmsinm.m` (Algorithm 6.2; doubling loop `Cold = C; C = I - 2*S^2; S = 2*Cold*S;`, diagonal blocks of the Schur form recomputed exactly after every step), patched in that one line to `C = 2*Cold^2 - I`, 90-digit references. (a) Dense normal matrices with the code's no-Schur option: for eigenvalues $\pm\rho$ the winner is predicted case by case by the sign of $L=\sum_i\log\tan^2a_i$ over the angles $a_i=\rho\,2^{i-s}$ the code actually meets ($s$ read from the code); agreement $\ge70\,\%$ among cases with $|L|>1$, and no systematic advantage for $I-2S^2$ over the family (geometric-mean error ratio within a factor 3 of 1). For the log-spread spectrum $I-2S^2$ wins in $\ge90\,\%$ of cases with $s\ge4$. (b) Default Schur path: normal matrices come out exact to a few $u$ in both variants (diagonal recomputed), no difference; non-normal matrices (triangular, Jordan, `gallery` frank, kahan, triw, grcar, lesp, chebspec) favour the original $I-2S^2$ in $\ge70\,\%$ of cases, reproducing the authors' observation | 🤔 |
| H13 | *(added after run 10, before run 11)* In the $\pm\rho$ family the code's seed $X=A/2^s$ is bit-identical along each series $\rho=a_0 2^j$ (scaling by 2 is exact), so the $s=0$ case measures the seed error vector $(|\delta S_0|,|\delta C_0|)$. Propagating that measured vector through the products of the exact $2\times2$ Jacobians at the angles $a_0,2a_0,\dots$ (entries taken in absolute value) predicts the measured sine and cosine errors of *both* variants within a factor 2 for every $s=1..12$ in both series ($a_0=6$, $m=14$ and $a_0=8$, $m=16$); fresh rounding is negligible there. Corollary: the systematic win of $2C^2-I$ on this family comes from the seed's sine being less accurate than its cosine at $\|X\|\approx\theta_m$, which $I-2S^2$ then amplifies by $4|\sin a_0|$ while discarding the accurate $C_0$ | 🤔 |
| H11 | approximation on $[-a,a]$: degree for $10^{-16}$ by Chebyshev interpolation $\approx21$ at $a=\pi$ (one period), $\approx29,35,46$ at $a=2\pi,3\pi,5\pi$ (about 6 per extra period); Taylor needs more; the recurrence polynomial is the Taylor polynomial with damped coefficients (cubic ratio $1-4^{2-m}$, all ratios $\to1$); the recurrence covers large $|x|$ by adding $\tfrac32\log_2|x|$ levels (built-in range reduction), a fixed polynomial never does | ✅ degrees 13, 16, 21, 28, 34, 44 (result 9) |

## Results

**1. Exact identity, exact equivalence (H1, H2 ✅).** `FullSimplify` gives $0$ for $\sigma(x)-\sqrt2[\sigma(-x/2)(\sigma(x/2)-\sigma(-x/2))+\tfrac12]$; the submitted code at $x/\sqrt2$ and `diagSinDoubling[x, m]` agree as polynomials for $m\le5$; the pair form $(s,c)\mapsto(2sc,1-2s^2)$ and the complex form $z\mapsto1+2i\,\mathrm{Im}(z)z=z^2-(|z|^2-1)$ reproduce it for $m\le6$. So the recurrence is: seed $(\sin t,\cos t)\approx(t,1)$ at $t=x/2^{m-1}$, then $m-1$ exact doublings.

**2. Polynomial structure (H3 ✅, degree ❌).** $\sigma_m=(S_m+C_m)/\sqrt2$ with $S_m$ odd, $C_m$ even, all coefficients dyadic rationals (largest denominator $2^{11}$ at $m=4$, $2^{195}$ at $m=7$); the $\sqrt2$ is only the global normalisation of $\sigma$. In the submitted variable $y=x/\sqrt2$ the odd powers get rational coefficients and the even ones $\mathbb Q\sqrt2$: `1/Sqrt[2] + y - y^2/Sqrt[2] - y^3/4` at $m=3$. The degree is **not** $2^{m-1}$: because $c^2$ is never formed, $\deg s'=\deg s+\deg c$ and $\deg c'=2\deg s$, so

$$\deg S_m=J_m=\frac{2^m-(-1)^m}{3}=1,1,3,5,11,21,43,85,\qquad \deg C_m=2J_{m-1},\qquad \deg\sigma_m=\lceil 2^m/3\rceil=1,2,3,6,11,22,43,86$$

(Jacobsthal numbers). Euler's variant has degree $2^{m-1}$. The submitted $m=4$ plot is the degree-6 polynomial
$$S_4=x-\tfrac{5}{32}x^3+\tfrac1{256}x^5,\qquad C_4=1-\tfrac12x^2+\tfrac1{32}x^4-\tfrac1{2048}x^6 .$$

**3. Error law (H4 ✅) and its closed form 🔬.** Pre-registered: cubic coefficient of $S_m$ is $-\tfrac16(1-4^{2-m})$ ($m=2..7$ exact), quartic of $C_m$ is $\tfrac1{24}-\tfrac{4^{2-m}}6$ ($m=3..7$ exact), hence $\sigma_m-\sigma=4^{2-m}(x^3-x^4)/(6\sqrt2)+O(x^5)$ for $m\ge3$; the $x^5$ coefficient times $4^{m-2}$ converges to $-1/(12\sqrt2)$. That limit suggested a closed form, derived after run 01 and then tested on quantities not used in the derivation (`scripts/02`):

- *Pythagorean defect dies super-exponentially.* Exactly, $(2sc)^2+(1-2s^2)^2-1=4s^2\,(s^2+c^2-1)$, so $\Delta_m=S_m^2+C_m^2-1=t^2\prod_{j}4S_j^2\approx x^{2m}/2^{m(m-1)}$ (the exact product formula matches to $0$; at $x=1$, $m=6$: $8.4\cdot10^{-10}$ vs the estimate $9.3\cdot10^{-10}$). Measured defect ratios per level at $x=1$ are $4^8,4^9,\dots$, not a constant.
- *The whole error is a phase error.* With $\theta_m(x):=\arg(C_m+iS_m)-x$: $4^m\theta_m(x)/x^3\to8/3$ at $x=\tfrac12,1,2,3,\pi$ ($2.66667$ at $m=14$); $\theta_m-\tfrac83x^3/4^m=\tfrac{256}{5}x^5/16^m+O(x^7)$ ($m=6,7,8$, ratio exactly 16). Mechanism: the first step sends $(t,1)$ to $(2t,1-2t^2)$, whose phase error is $\arctan\frac{2t}{1-2t^2}-2t=\tfrac43t^3-\tfrac85t^5+\dots$ and whose defect is $4t^4$; after that the point is on the circle up to the super-exponentially small defect, and *on the circle the step is exactly $\theta\mapsto2\theta$*, so $\theta_m=2^{m-2}\cdot\tfrac43(x/2^{m-1})^3=\tfrac83x^3/4^m$.
- *Consequently*
$$\sigma_m(x)-\sigma(x)=\frac{8}{3}\,\frac{x^3}{4^m}\cos\!\left(x+\frac\pi4\right)+O(16^{-m}),\qquad\text{equivalently}\qquad \sigma_m(x)=\sigma(\tilde x),\ \ \tilde x-x=\frac83\frac{x^3}{4^m}\,(1+O(4^{-m})).$$
The ratio of the measured error to the first term is $1.0000$–$1.00014$ at $m=10$ for $x\le\pi$, and $1.02,\,1.07,\,1.35,\,2.34$ at the submitted $m=4$ for $x=\tfrac12,1,2,3$ (at $x=3$ the seed angle $3/8$ is outside the linear regime). The recurrence returns the exact function at a stretched argument; the amplitude is exact to all orders $4^{-km}$.

**4. Is it any good? (H5 ✅, with the comparison corrected to the true degree.)** Max error on $[-3,3]$, grid of 3001 points, 60 digits:

| $m$ | $\deg\sigma_m$ | recurrence | Taylor, same degree | Chebyshev interpolant, same degree | Euler step (degree $2^{m-1}$) |
|---|---|---|---|---|---|
| 4 | 6 | $0.527$ (at $x=3$; $0.054$ at $x=-3$) | $0.376$ | $0.0047$ | $0.674$ |
| 5 | 11 | $0.074$ | $9.2\cdot10^{-4}$ | $3.9\cdot10^{-7}$ | $0.281$ |
| 6 | 22 | $0.0147$ | $2.9\cdot10^{-12}$ | $6.2\cdot10^{-19}$ | $0.126$ |
| 7 | 43 | $0.0035$ | $2.8\cdot10^{-34}$ | $3.0\cdot10^{-47}$ | $0.060$ |

Bits of accuracy on $[-3,3]$: $0.9$ at $m=4$, $6.1$ at $m=6$, $14.2$ at $m=10$; two bits per level from $m\ge6$ (ratios $4.15,4.03,4.007,4.002$). In the degree $d\approx2^m/3$ the error is $\approx\tfrac{8}{27}\,x^3|\sigma(-x)|/d^2$, algebraic, against super-geometric for Taylor and Chebyshev. After the standard reduction to $[-\pi/4,\pi/4]$, double precision needs $m=27$ (law: $\tfrac83(\pi/4)^3/4^m\le2^{-53}$; measured $2.9\cdot10^{-16}$ at $m=26$, $7.2\cdot10^{-17}$ at $m=27$), i.e. 52 multiplications, where a degree-13 Taylor polynomial in $x^2$ needs 7 for $2\cdot10^{-14}$. So: as a polynomial approximation it wastes its degree; as an algorithm it is Euler's compound-interest formula, correct but slow; the plot at $m=4$ looks right near $0$ because the error is $\propto x^3$ and has one bit at the ends.

**5. Variants (H6, H7 ✅).** Euler's step $c\leftarrow c^2-s^2$ with the linear seed: ratios $2.40,2.23,2.12,2.06,2.03,2.01$; leading error $\frac{x^2}{2n}\sigma(x)-\frac{x^3}{3n^2}\sigma(-x)$ with $n=2^{m-1}$, which is the $\log(1+ix/n)$ expansion of $(1+ix/n)^n$: radius $(1+t^2)^{n/2}\approx1+x^2/2n$. The renormalised step removes the radial error entirely (result 3), which is the gain $2\to4$. Cubic seed $(t-t^3/6,1-t^2/2)$ with the renormalised step: ratios $\to16.01$, leading error $-\tfrac45\,x^5\sigma(-x)/16^m$ ($-x^5/(5120\sqrt2)$ at $m=3$), again a pure phase error: the cosine seed error $-t^4/24$ becomes the first-step phase $-t^5/12$ and is doubled $m-2$ times ($-\tfrac23x^5/16^m$), the sine seed error $-t^5/120$ is doubled $m-1$ times ($-\tfrac2{15}x^5/16^m$). Cubic seed with Euler's step: ratios $\to8.03$, leading error $-x^4\sigma(x)/(3\cdot8^m)$, predicted before the run from the radius $(1-t^4/24)^{2^{m-1}}$ and exact at $m=3,4,5$.

**6. Floating point: the submitted step is the stable one (H8 ✅/❌, better than predicted).** Scalar test, machine precision, seed $(\sin t,\cos t)$ correctly rounded at $t=x/2^s$, 60 random $x\in[\tfrac12,3]$, 40-digit reference. Median error in units of $u=2^{-52}$:

| doublings $s$ | 5 | 10 | 15 | 20 | 25 | 30 | 35 | 40 |
|---|---|---|---|---|---|---|---|---|
| $c\leftarrow1-2s^2$ (submitted) | $1.0$ | $1.2$ | $1.5$ | $1.5$ | $1.5$ | $1.6$ | $1.6$ | $1.6$ |
| $c\leftarrow c^2-s^2$ (Euler) | $4.5$ | $119$ | $3.3\cdot10^3$ | $1.3\cdot10^5$ | $4.4\cdot10^6$ | $3.0\cdot10^7$ | $3.0\cdot10^7$ | $3.0\cdot10^7$ |
| $c\leftarrow2c^2-1$ (Serbin–Blalock) | $68$ | $7.1\cdot10^4$ | $6.9\cdot10^7$ | $7.0\cdot10^{10}$ | $6.5\cdot10^{13}$ | $6.9\cdot10^{15}$ | $6.9\cdot10^{15}$ | $6.9\cdot10^{15}$ |

(entries are the printed $\mathrm{err}/(u2^s)$ multiplied back by $2^s$; the printed output is regenerated by running `scripts/03_rounding_growth.wl`, `.out` files are gitignored in this repo). The Serbin–Blalock step grows by $2^5=32$ per five levels ($30.7,31.5,28.9$) until it saturates: at $x=1.7$, $s=30$ its result is wrong by $0.7$ (phase error $3\cdot10^{15}u$). Euler's step grows by $2$ per level. The submitted step **does not grow at all**: at $x=1.7$, $s=30$ the phase error is $3u$ and the radius error $1u$. All three saturate near $s\approx26$ because for $a<2^{-26}$ the rounded $\cos a$ is exactly $1$ and the deep levels are exact.

Why the pre-registered yardstick $u\,2^s$ was wrong for the stable step, and why it is stable: rounding is *relative*, so the phase error injected at a level with angle $a_j$ is $u\,a_j$, and the doubling that follows exactly undoes that smallness, $2^{s-j}\,u\,a_j=u\,x$; the total is $\lesssim s\,u\,|x|$ with random signs. The radial channel, where $c\approx1$ injects *absolute* errors $u$, is damped by the exact factor $4s^2\approx4a_j^2$ (result 3). With $c\leftarrow2c^2-1$ that channel is instead multiplied by $4c^2\approx4$ per step (exact: $(2sc)^2+(2c^2-1)^2-1=4c^2\Delta$), and with $c^2-s^2$ by $2+\Delta$. First order in a matrix perturbation $(E_S,E_C)$, for $C\leftarrow I-2S^2$: $E_C'=-2(SE_S+E_SS)$ and $E_S'=2(E_SC+SE_C)$, both weighted by $S$ where it matters; for $C\leftarrow2C^2-I$: $E_C'=2(CE_C+E_CC)\approx4E_C$. This is the mechanism that Al-Mohy–Higham–Relton (2015) leave open. In §6, after (6.1): "We have found empirically that using $\cos(2X)=I-2\sin^2X$ generally gives more accurate computed results, sometimes significantly so, though a theoretical explanation for this observation is currently lacking"; and in §8, Concluding remarks: "A remaining open question is why the second double angle formula in (6.1) performs better in floating point arithmetic than the first in Algorithm 6.2 for simultaneous computation of the sine and cosine." Status: a complete argument for the scalar recurrence and a first-order one for matrices; not tested on matrices (their Algorithm 6.2 with Padé seeds, MATLAB `cosm_sinm`). A search found no published explanation (Bader–Blanes–Casas–Seydaoğlu 2021 adopt $I-2\sin^2$ without analysis; Mendenhall 2004, arXiv cs/0406049, discusses an instability of one doubling recurrence for single-precision sine–cosine pairs, abstract only read).


**7. Matrix test of the mechanism (H9).** What was done, in words. Take an $8\times8$ matrix $A$, halve it $s$ times, start from $(\sin X,\cos X)$ for the small $X=A/2^s$, and apply the double-angle step $s$ times in ordinary double precision, once with each of the three cosine formulas. Compare with $\sin A,\cos A$ computed to 90 digits (checked against Mathematica's `MatrixFunction` to $5\cdot10^{-15}$). Two seeds: "exact to rounding" (the 90-digit values rounded to double, so that *only* the doubling steps make errors) and a realistic degree-25 Taylor polynomial at $\|X\|=1$. Five matrices: M1 symmetric with eigenvalues spread over $[-1,1]$; Mlog symmetric with eigenvalues $1,\tfrac12,\dots,\tfrac1{128}$; M2 symmetric with eigenvalues $\pm1$ only; M3 upper triangular with small diagonal (non-normal); M5 four $2\times2$ Jordan blocks (non-normal). Errors below are relative Frobenius errors of $\cos A$ in units of $u=2^{-52}$ (`scripts/04`, `07`, `08`).

(a) *Over-scaled regime* ($\|A\|=1$ fixed, $s$ extra doublings, exact seed), M1:

| $s$ | 4 | 12 | 20 | 28 |
|---|---|---|---|---|
| $C\leftarrow I-2S^2$ | 0.7 | 0.9 | 0.8 | 1.0 |
| $C\leftarrow C^2-S^2$ | 4.7 | 911 | $1.9\cdot10^5$ | $1.5\cdot10^7$ |
| $C\leftarrow2C^2-I$ | 100 | $2.1\cdot10^6$ | $1.5\cdot10^{11}$ | $1.2\cdot10^{15}$ |

M3 and M5 give the same numbers within a factor 2. The scalar laws (flat, $2^s$, $4^s$) survive the passage to matrices, normal or not. ✅

(b) *Where the error sits.* The pre-registered diagnostic on M1 could not discriminate: its eigenvalues are within a factor 7, so every eigencomponent passes through nearly the same number of small angles, and indeed the $2C^2-I$ error was uniform ($2.4\cdot10^5$ to $1.2\cdot10^6u$) across components. Re-run, post hoc, on Mlog in the realistic regime ($k=s=14$), in the eigenbasis of $A$:

| eigenvalue $\lambda$ of $X$ | 1/128 | 1/64 | 1/32 | 1/16 | 1/8 | 1/4 | 1/2 | 1 |
|---|---|---|---|---|---|---|---|---|
| small-angle steps | 8 | 6 | 6 | 5 | 4 | 3 | 2 | 1 |
| $2C^2-I$ error / $u$ | 182000 | 289000 | 12100 | 5470 | 11400 | 9700 | 1710 | 474 |
| $I-2S^2$ error / $u$ | 32 | 1300 | 220 | 251 | 1820 | 833 | 2420 | 5030 |

The two formulas put their error at opposite ends of the spectrum: $2C^2-I$ in the smallest eigenvalues (the ones that pass through many small angles, where its multiplier is $\approx4$ per step), $I-2S^2$ in the largest (the conditioning floor, phase error $\approx u\Lambda$ with $\Lambda=2^{14}\lambda$). The quantitative model needs a correction: the pre-registered $\prod4\cos^2$ is the multiplier of the Pythagorean *defect*, while the error vector $(\delta s,\delta c)$ propagates by the $2\times2$ Jacobian of the step at the exact angle, $\begin{pmatrix}2c&2s\\-4s&0\end{pmatrix}$, $\begin{pmatrix}2c&2s\\-2s&2c\end{pmatrix}$, $\begin{pmatrix}2c&2s\\0&4c\end{pmatrix}$ for the three variants. Products of these along the angle sequence with unit injections after every step reproduce the ordering and the trends across the 24 cells (Spearman rank correlation 0.78; model values span $2.8\cdot10^3$ to $1.6\cdot10^6$) but overestimate every cell by a factor 3 to 30 (geometric mean 12), because real injections are relative ($u|s|$, $u|c|$) and have random signs. Structure confirmed, constants not nailed.

(c) *Realistic regime* ($A=2^kA_0$, $s=k$, Taylor seed), cosine error in units of $u$:

| $k=s$ | 2 | 6 | 10 | 14 |
|---|---|---|---|---|
| Mlog, $I-2S^2$ | 1.0 | 29 | 351 | 2840 |
| Mlog, $C^2-S^2$ | 2.2 | 28 | 581 | 4870 |
| Mlog, $2C^2-I$ | 8.4 | 1260 | 8530 | 157000 |
| M2, $I-2S^2$ | 2.5 | 324 | 334 | 21900 |
| M2, $C^2-S^2$ | 1.6 | 57 | 403 | 3880 |
| M2, $2C^2-I$ | 2.1 | 59 | 64 | 4330 |

For Mlog, $I-2S^2$ sits at the conditioning floor ($\approx0.17\cdot2^ku$), Euler's step 1–2× above it, $2C^2-I$ 20–55× above it, growing like $4^k$ until $k\approx7$ (when the smallest eigenvalue runs out of small angles) and like the floor afterwards. For M2 the preference **reverses**: $I-2S^2$ is the worst of the three. The mechanism predicts this: all eigenvalues of $X$ are $\pm1$, every component meets the angles $1,2,4,8,16,32,\dots$, and along that sequence $\prod4\sin^2a=33.9$ while $\prod4\cos^2a=1.2$ ($k=6$); the $2\times2$ model gives component errors $\{380,71,81\}u$ against measured medians $\{91,15,18\}u$, the same proportions. Non-normal matrices: M3 at $k=6,8$: $3.6/19/317$ and $42/337/2380$ ($I-2S^2$ 60–90× better than $2C^2-I$); M5 at $k=4,10$: $2.7/12/57$ and $188/623/2370$, the advantage shrinking from 21× to 13× as $\|\cos A\|_F$ grows to 1400. M1 (spectrum ratio 7, about three small-angle steps): the three variants within a factor 1–4 of each other.

*What this says about the 2015 open question.* The difference between $I-2\sin^2X$ and $2\cos^2X-I$ is decided eigencomponent by eigencomponent, by the products of $4\sin^2a$ and $4\cos^2a$ over the angles $a=\Lambda/2^s,\dots,\Lambda/2$ that the eigenvalue $\Lambda$ meets during the doublings. An eigenvalue much smaller than $\|A\|$ meets many small angles; there $2\cos^2X-I$ multiplies its rounding error by about 4 per step, $\approx(\|A\|/|\Lambda|)^2$ in total, and $I-2\sin^2X$ annihilates it. Non-normal matrices and spread spectra, which make up most of a test collection, are exactly this case; hence "generally more accurate, sometimes significantly so". The preference is not universal: when every eigenvalue has modulus $\approx\|A\|$ the outcome depends on the particular angle sequence, and for $\pm\|A\|$ it reverses. Falsifiable prediction for the authors' own code: on $A=\|A\|(2P-I)$ with $P$ a projection, Algorithm 6.2 should be more accurate with $2\cos^2X-I$. Not run here (no MATLAB or Octave on this machine); the paper's Padé seeds and Schur-form details are not reproduced, only the doubling phase.

**8. The single-function form (H10 ✅).** Three findings. *Cost:* per level it needs $g(x/2)$ and $g(-x/2)$, two multiplications plus two by $\sqrt2$, against two multiplications for the pair; no saving. *Numerics:* the sine is hidden in the difference $g(x)-g(-x)$ of two numbers near $1/\sqrt2$; at $t=2^{-20}$ the recovered sine has relative error $3.6\cdot10^4u$ where the pair form stores it exactly, so the injected phase error is $u$ instead of $u\,a_j$ and the stability of result 6 is lost: median error $4.6,\,77,\,3500,\,1.2\cdot10^5,\dots,1.3\cdot10^{11}u$ at $s=5,10,\dots,40$, growth $\approx32$ per five levels, while the pair form stays at $1.0$–$1.25u$. *Evaluation as written:* the recursion calls the seed $3^{m-1}$ times ($1,3,9,27,81,243,729$ measured for $m\le7$) unless memoised; the pair form costs $2(m-1)$ multiplications. What survives is conceptual: the equation $g(x)=\sqrt2[g(-x/2)(g(x/2)-g(-x/2))+\tfrac12]$ forces $g(0)=1/\sqrt2$, leaves $g'(0)=\lambda/\sqrt2$ free (the order-1 equation is $0=0$), and determines every further coefficient (the coefficient of $a_n$ at order $n$ is $1-2^{1-n}$ for odd $n$ and $1$ for even $n$, never zero for $n\ge2$); the unique power-series solution is $\sin(\lambda x+\pi/4)$ (verified to order 9, `scripts/09`). It is the $\pi/4$ analogue of the classical characterisation of $\cos$ by $f(2x)=2f(x)^2-1$.

**9. Not wasting the degree, and periods (H11 ✅).** On one period $[-\pi,\pi]$:

| degree | 6 | 11 | 14 | 22 | 30 |
|---|---|---|---|---|---|
| Taylor at 0 | 0.52 | $1.6\cdot10^{-3}$ | $1.8\cdot10^{-5}$ | $8\cdot10^{-12}$ | $2\cdot10^{-19}$ |
| Chebyshev interpolant | $6.4\cdot10^{-3}$ | $6.7\cdot10^{-7}$ | $9.5\cdot10^{-10}$ | $1.8\cdot10^{-18}$ | $2\cdot10^{-28}$ |
| recurrence of that degree | 0.61 | 0.079 | | 0.015 | |

The Chebyshev interpolant (nodes at $a\cos\frac{(2k+1)\pi}{2(d+1)}$) is within a factor $1+\Lambda_d\approx3$ of the true minimax polynomial for these degrees, so "best" here means Chebyshev up to a small constant. Degree needed for $10^{-16}$ on $[-a,a]$:

| half-width $a$ | $\pi/4$ | $\pi/2$ | $\pi$ | $2\pi$ | $3\pi$ | $5\pi$ |
|---|---|---|---|---|---|---|
| periods covered | 1/4 | 1/2 | 1 | 2 | 3 | 5 |
| Chebyshev | 13 | 16 | 21 | 28 | 34 | 44 |
| Taylor | 16 | 21 | 28 | 39 | 50 | 69 |

So yes, a polynomial covers several periods, at about 6 extra degrees per period for 16 digits (the pre-registered 21, 29, 35, 46 were within two), and it is useless outside its interval, where it diverges. Nobody pays that price: one reduces the argument modulo $2\pi$ and by symmetry to $[-\pi/4,\pi/4]$ and uses degree 13. Why the recurrence wastes its degree: its polynomial *is* the Taylor polynomial with damped coefficients. The ratio of the $x^k$ coefficient of $S_m$ to that of $\sin$ is exactly $1-4^{2-m}$ at $k=3$ and tends to $1$ for every $k$ ($m=5$: $1,\,0.984,\,0.850,\,0.577$ for $k=1,3,5,7$; $m=8$: $1,\,0.99976,\,0.9976,\,0.9915$); Euler's variant damps far more, $\prod_{j<k}(1-j/n)$, i.e. $1,\,0.66,\,0.21,\,0.02$ at $n=8$. What the recurrence offers instead is built-in range reduction: its error $\tfrac83|x|^3/4^m$ grows only like $|x|^3$, so $10^{-16}$ at $|x|=\pi,\,10\pi,\,100\pi$ costs $m=30,35,40$ levels (measured $5\cdot10^{-17}$ each), 58–78 multiplications, and the polynomial it secretly evaluates has degree $3.6\cdot10^8$, $1.1\cdot10^{10}$, $3.7\cdot10^{11}$. Halving the argument until it is small, then doubling back, is range reduction done by arithmetic instead of by $\bmod 2\pi$; it costs $\tfrac32\log_2|x|$ extra levels.

## Self-adversarial check

- **Not new, the method.** Euler 1748 §138 is the seed, Serbin–Blalock 1980 the algorithm, Al-Mohy–Higham–Relton 2015 the step. The submitted recurrence is the textbook scaling-and-squaring skeleton with the weakest admissible seed. Documented as such.
- **What is ours, and how much.** (a) The single-function packaging by the self-dual phase: a change of variables. (b) The exact defect recursion $\Delta'=4s^2\Delta$ and its two consequences, pure phase error with $\lim4^m\theta_m=\tfrac83x^3$ and no rounding growth: elementary, two lines each; I did not find them written down, but they could sit in an exercise somewhere. (c) The explanation of the 2015 open question: real as a scalar statement, first-order for matrices, untested against their code. Not a breakthrough; the size of a one-page note.
- **Hindsight.** The phase law was formulated after seeing the $x^5$ coefficient of run 01; it was then checked on the backward error, on $x=2,3,\pi$, and on the Euler-plus-cubic constant $-1/1536$, which was predicted before being computed. The H8 ordering was predicted; the stable step came out better than predicted, and the reason (relative rounding) was understood after the fact. Both are recorded as such.
- **Falsified details.** Degree $2^{m-1}$ (I pattern-matched "squaring doubles the degree" without noticing that $c^2$ is never formed). Yardstick $u\,2^s$ for the stable step.
- **Follow-up (evening).** The H9b diagnostic was mis-designed (M1's spectrum too narrow), caught only by the result; the re-run on Mlog is post hoc and labelled so. The pre-registered multiplier $\prod4\cos^2$ was the wrong object (defect, not error); the $2\times2$ Jacobian model is the right one but its constants are off by 3–30×, so the component-level claim is "ordering and trends", not "numbers". The pre-registered "$I-2S^2$ is never the worst" was false, and the case where it fails (eigenvalues $\pm\|A\|$) is the one the mechanism itself pointed to; had this not been written down first, it would have been easy to call it noise. The 2015 algorithm itself was not run; what was tested is the doubling phase with Taylor seeds.
- **Answer to Jan's three questions.** Classical: yes, in the lineage above. $\sqrt2$: only the normalisation of $\sin(x+\pi/4)$; the method itself is rational, with dyadic coefficients. Good: as an approximation no (degree wasted, 1 bit at $|x|=3$ for $m=4$, 52 multiplications for double precision); as a recurrence yes, and in the one respect that matters numerically, the choice $c\leftarrow1-2s^2$ is exactly the forward-stable one.

## Considered and rejected

- *Higher-order seeds.* That is Serbin–Blalock with Taylor or Padé; nothing to add beyond result 5.
- *Chebyshev-economising $\sigma_m$.* It would only become a worse Chebyshev approximant of degree $\lceil2^m/3\rceil$; result 4 already has the honest one.
- *Chebyshev composition.* $c\mapsto2c^2-1$ is $T_2$, so Serbin–Blalock is $T_{2^s}(c_0)$; the submitted step mixes $s$ and $c$ and is not a Chebyshev composition. No arithmetic content either way; channel mismatch with this repo's Pell and Chebyshev themes.
- *The $O(16^{-m})$ term of the phase.* A finite computation ($\tfrac{256}5x^5/16^m+\dots$); no insight expected.
- *Done in the evening:* the matrix test (result 7). *Still Jan's call:* run the authors' MATLAB `cosm_sinm` on a $\pm\|A\|$-spectrum matrix, where the mechanism predicts the reversed preference; and calibrate the $2\times2$ model (relative, random-sign injections) if a note to the authors is wanted. Neither can be done on this machine (no MATLAB or Octave).
- *Chebyshev economisation, minimax by Remez for the tables of result 9:* the interpolant is within a factor $\approx3$ of minimax; not worth the implementation.

## Scripts and figures

- `scripts/01_doubling_recurrence.wl` — checks A–F (identity, pair/complex form, polynomial structure, error law, sup errors at degree $2^{m-1}$, variants) and figures `approximants.png`, `error-levels.png`, `convergence.png` (about 20 s).
- `scripts/02_phase_error_fair_degree.wl` — phase and defect decomposition, closed-form error, degrees, comparison at the true degree, levels for double precision. Written after run 01.
- `scripts/03_rounding_growth.wl` — H8 floating-point test and `rounding-growth.png`.
- `scripts/04_matrix_mechanism.wl` — H9: matrix doubling in machine arithmetic, 90-digit reference, over-scaled and realistic regimes, five matrices (3 s). `scripts/07_eigencomponents_figure.wl` — post-hoc eigencomponent diagnostic on Mlog and M2, figure `matrix-variants.png`. `scripts/08_linearised_propagation.wl` — $2\times2$ Jacobian model vs measured components.
- `scripts/05_single_function_rounding.wl` — H10. `scripts/09_functional_equation_uniqueness.wl` — power-series uniqueness. `scripts/06_approximation_theory.wl` — H11 tables (30 s).
- `figures/approximants.png` — $\sigma$ and $\sigma_m$, $m=1..4$, on $[-\pi,\pi]$. `figures/error-levels.png` — $|\sigma_m-\sigma|$ on $[-3,3]$, $m=2..7$. `figures/convergence.png` — max error vs $m$ for the three variants of result 5. `figures/rounding-growth.png` — result 6. `figures/matrix-variants.png` — result 7c, cosine error vs $k$ for the log-spread and the $\pm1$ spectrum.
