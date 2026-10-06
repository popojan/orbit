# Square-root Nomograph and its Dipole Reading

**Date:** 2026-05-29
**Status:** Closed — analysis complete, no follow-up directions kept
**Epistemic tag:** 🔬 NUMERICALLY VERIFIED (algebraic identities checked by `FullSimplify`)

## Setup

Jan brought a Mathematica picture built around two equivalent constructions:

```mathematica
sol[m_, n_] := {(-n + n^(2 m))/(-1 + n),
   Sqrt[((n^2 - n^(2 m)) (-1 + n^(2 m)))/(-1 + n)^2]};

pow[n_, m_] := {x, y} /. Solve[
   {n^(2 m) == x^2 + y^2,
    ((n + 1)/2)^2 == (x - (n - 1)/2)^2 + y^2}, {x, y}];
```

`pow` and `sol` describe the same point: the intersection of

* the **n-circle** through $(-1,0)$ and $(n,0)$ — centre $((n-1)/2,0)$, radius $(n+1)/2$, and
* the **|z|-circle** of radius $n^m$ centred at the origin.

Plotted for $m \in \{1, 1/2, 1/3, 2/3, 4/5, 15/16, 127/128\}$ across $n \in [1,1000]$, the curves $C_m = \{\text{sol}[m, n] : n > 1\}$ trace out an "isoline" foliation that, except for $m = 1/2$ (the $y$-axis) and $m = 1$ (the $x$-axis), visibly bend.

The session asked three questions:

1. Is there a global transformation that straightens every $C_m$?
2. Geometrically, how does one construct $n^{p/q}$ from this picture?
3. Does the bending have a physical-field reading?

## Algebraic identities (`scripts/01-verify-isolines.wl`)

All `FullSimplify`-verified at zero on $n > 1$, $0 < m < 1$:

| Identity | Meaning |
|---|---|
| $Y^2 = (X+1)(n - X)$ | $(X,Y)$ lies on the n-circle (Thales' diameter $[-1, n]$) |
| $X^2 + Y^2 = n^{2m}$ | $(X,Y)$ is at distance $n^m$ from the origin |
| $\cos^2\theta = \dfrac{n^{2m}-1}{n^2-1}$ | $\theta = \arg(z+1)$ is the inscribed angle at $(-1,0)$ |

**Initial position.** $(X,Y)\big|_{n=1} = (2m-1,\; 2\sqrt{m(1-m)})$, which lies exactly on the unit circle. Every $C_m$ starts there at angle $2\arcsin\sqrt m$ from the positive $x$-axis.

**Asymptotics as $n\to\infty$** (verified symbolically):

* $\tfrac12 < m < 1$: $X \sim n^{2m-1}$, $Y \sim n^m$, slope $Y/X \sim n^{1-m} \to \infty$. The curve does **not** asymptote to a ray. It does asymptote to the algebraic curve
  $$Y^2 \;\sim\; X^{2m/(2m-1)}$$
  with coefficient $1$. Concretely $m = 2/3, 3/4, 4/5, 15/16$ give $Y^2 \sim X^4, X^3, X^{8/3}, X^{15/7}$ — all confirmed.
* $0 < m < 1/2$: $X \to -1$, $Y \sim n^m \to \infty$; the curve approaches the vertical asymptote $X = -1$.
* $m = 1/2$: $X \equiv 0$, exact $y$-axis.

**Correction to in-session claim.** An earlier claim "asymptotic ray of slope $\sim n^{1-m}$" was wrong — a ray has constant slope, and $n^{1-m}$ varies with $n$. The slope diverges; the right invariant is the asymptotic algebraic curve above.

## Nomograph reading of $n^{p/q}$

The picture is a **nomograph**: $n^{p/q} = |OP|$ where $P = C_{p/q} \cap (\text{n-circle})$. This splits the work into two independent pieces:

| Job | Difficulty |
|---|---|
| Anchor base $n$: draw the n-circle | One compass move |
| Anchor exponent $p/q$: pre-draw $C_{p/q}$ | Algebraic curve, parameterised by $u = n^{1/q}$: $X = (u^{2p} - u^q)/(u^q - 1)$, $Y^2 = (u^{2q} - u^{2p})(u^{2p} - 1)/(u^q - 1)^2$ |

So:

* $q = 2$: $C_{p/2}$ contains the $y$-axis — classical compass-and-straightedge (mean proportional);
* $q = 2^k$: iterate the $y$-axis intersection $k$ times;
* odd $q \ge 3$: $C_{p/q}$ has degree $> 2$ (e.g. $C_{1/3}$ asymptotes to a cuspidal cubic $Y^2 \sim X^3$); not compass-and-straightedge, but well-defined as a re-usable template.

The picture's value is the **factorisation** into "depends only on $n$" (a compass circle) and "depends only on $p/q$" (a re-usable curve). The bending is the unavoidable algebraic content of the second factor.

## Dipole reading (`scripts/02-dipole-check.wl`)

Three identities, all `FullSimplify`-verified at zero:

$$\boxed{\;\dfrac{1}{n+1} \;=\; \operatorname{Re}\dfrac{1}{z+1}, \qquad \Delta\!\operatorname{Re}\dfrac{1}{z+1} = 0, \qquad \log|z| = m\,\log n\;}$$

* The first two together say that **$1/(n+1)$ is the 2D electric-dipole potential** of a unit dipole at $z = -1$ oriented along $+x$. Its equipotentials are circles through $(-1,0)$ tangent there to the dipole axis — exactly the n-circles. The conjugate field lines $\operatorname{Im}\,1/(z+1) = \text{const}$ are circles through $(-1,0)$ tangent to the $x$-axis (orange dashed curves in the figure).
* The third says **$m$ is the ratio of two harmonic potentials**: the origin-monopole potential $\log|z|$ and the dipole-derived potential $\log n$.

**Rectifying chart.** Choose coordinates
$$\xi = \log|z|, \qquad \eta = \log n.$$
Then $\xi = m\,\eta$, so every $m$-isoline is a **straight ray through the origin** with slope $m$ in $(\xi,\eta)$, and every $n$-isoline is a horizontal line $\eta = \log n_0$. This is the cleanest global rectification: it uses two harmonic potentials as coordinates.

The Möbius map $w = 1/(z+1)$ also straightens the $n$-foliation (to vertical lines $\operatorname{Re}(w) = 1/(n+1)$, i.e. the dipole-at-$-1$ becomes a uniform field at infinity), but does **not** straighten the $m$-foliation — that needs the log-log chart.

## Figure

![Dipole nomograph](figures/dipole-nomograph.png)

*Left: Cartesian view. Blue n-circles are dipole equipotentials at $(-1,0)$; orange dashed circles are the orthogonal field lines; coloured $m$-isolines bend across the foliation. Right: rectified $(\log|z|, \log n)$ view. Same $m$-isolines become straight rays through the origin, $n$-isolines become horizontal.*

## Scope and limitations

* The dipole reframe makes the $n$-foliation a standard physical field, but does **not** make non-constructible roots (odd $q$) classically constructible. The algebraic obstruction (Wantzel) is intrinsic to the $m$-coordinate.
* The $m$-field is not itself harmonic — it is a ratio of two harmonic potentials, so it has Laplacian determined by the gradients of $\log|z|$ and $\log n$.
* No new theorem; this is a clean unification of three viewpoints (nomograph / Möbius / electrostatics) on a familiar picture.

## Open / considered and rejected directions

Pre-write gate-check (per CLAUDE.md Socratic protocol):

| Candidate direction | Verdict |
|---|---|
| Use the dipole reading to extend to higher-pole potentials (quadrupole etc.) and read off composite exponents | **Rejected** (channel mismatch). Quadrupole equipotentials are different families of circles; they would label a different scalar, not a higher exponent. |
| Treat $m(z) = \log_n |z|$ as a generalised harmonic conjugate | **Rejected**. $m$ is a ratio of harmonics, not a harmonic conjugate of either. The natural object is the pair $(\xi, \eta)$, not a single complex potential. |
| Re-do the construction with monopole at $z_0 \neq 0$, dipole at $z_1 \neq -1$, and ask which families of bases / exponents result | **Speculative**. Would need a check of which two-charge configurations give clean $n^m$-style readings. Filed but not pursued. |

## References to surrounding work

* `Orbit/Kernel/SquareRootRationalizations.wl` and the parent square-root telescope program: this picture is the underlying geometric scaffold for the $\sqrt{}$ construction at $m = 1/2$.
* `docs/sessions/2026-04-19-rational-seed-arithmetic/` — Möbius reframings of orbit constructions.
