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
| H1 | the step is an exact identity for $\sigma$: $\sigma(x)=\sqrt2[\sigma(-x/2)(\sigma(x/2)-\sigma(-x/2))+\tfrac12]$; the submitted code at $x/\sqrt2$ equals `diagSinDoubling[x, m]` | 🤔 |
| H2 | pair form $(s,c)\mapsto(2sc,1-2s^2)$ with seed $(x/2^{m-1},1)$ and complex form $z\mapsto1+2i\,\mathrm{Im}(z)z$, $\sigma_m=\mathrm{Im}(e^{i\pi/4}z_{m-1})$, reproduce `diagSinDoubling` exactly | 🤔 |
| H3 | $\sigma_m=(S_m+C_m)/\sqrt2$ with $S_m$ odd, $C_m$ even, $\deg=2^{m-1}$, all coefficients dyadic rationals; $\sqrt2$ only as the global factor. In the submitted variable $y=x/\sqrt2$ the coefficients alternate $\mathbb Q$ / $\mathbb Q\sqrt2$ by parity of the power | 🤔 |
| H4 | error law: $\sigma_m(x)-\sigma(x)=4^{2-m}\,\dfrac{x^3-x^4}{6\sqrt2}+O(x^5)$ for $m\ge3$. Mechanism: the cubic coefficient $-\alpha$ of $S$ obeys $\alpha\mapsto\alpha/4+1/8$ per doubling (fixed point $1/6$, contraction $1/4$), so $\alpha_m=\tfrac16(1-4^{2-m})$; the quartic coefficient of $C_m$ is slaved to it, $\tfrac1{24}-\tfrac{4^{2-m}}6$. Convergence is geometric with ratio $1/4$ per level, two bits per level | 🤔 |
| H5 | on $[-3,3]$ with $m=4$ (degree 8) the max error is of order $10^{-1}$ and asymmetric in $x$; Taylor of degree 8 at $0$ does better ($\le 3^9/9!\approx0.054$) and a degree-8 Chebyshev interpolant does better by two or more orders. In the degree $d=2^{m-1}$ the error decays only like $d^{-2}$ | 🤔 |
| H6 | Euler's step $z\mapsto z^2$ (cosine via $c^2-s^2$) with the same seed converges with ratio $1/2$ per level, leading error $O(x^2\,2^{-m})$ from the radius $(1+t^2)^{2^{m-2}}$; the renormalised cosine step $1-2s^2$ is the whole gain from ratio $1/2$ to $1/4$ | 🤔 |
| H7 | replacing the seed by $(t-t^3/6,\ 1-t^2/2)$ and keeping the step gives ratio $1/16$ per level, leading error $\propto x^5$: the standard scaling-and-squaring rule, error $\approx 2^{k}\times$ seed error at $x/2^k$ | 🤔 |
| H8 | *(added after runs 01–02, before run 03)* In floating point with a seed exact to rounding, after $s$ doublings the rounding error grows like $u\,2^s$ for the steps $c\leftarrow1-2s^2$ (submitted) and $c\leftarrow c^2-s^2$ (Euler), but like $u\,4^s$ for $c\leftarrow2c^2-1$ (Serbin–Blalock). Mechanism, exact algebra: the Pythagorean defect $\Delta=s^2+c^2-1$ obeys $\Delta'=4s^2\Delta$, $\Delta'=\Delta(2+\Delta)$, $\Delta'=4c^2\Delta$ respectively, so off-circle rounding errors are damped, doubled, or quadrupled per step, while phase errors double in all three. This would be the mechanism behind the open question closing Al-Mohy–Higham–Relton (2015): why $\cos2X=I-2\sin^2X$ beats $2\cos^2X-I$ in their Algorithm 6.2 | 🤔 |

## Results

(to be filled after the run)

## Self-adversarial check

(to be filled after the run)

## Scripts and figures

- `scripts/01_doubling_recurrence.wl` — all checks A–F and the three figures.
