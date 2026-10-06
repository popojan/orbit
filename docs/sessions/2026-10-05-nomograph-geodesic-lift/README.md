# Geodesic Lift of the Square-root Nomograph

**Date:** 2026-10-05
**Status:** Exploration; local theory complete, global existence open
**Epistemic tag:** 🔬 NUMERICALLY VERIFIED (formulas checked numerically/symbolically); local existence ✅ by Cauchy–Kowalevski; global existence ⏸️ OPEN
**Parent:** [`2026-05-29-nomograph-dipole`](../2026-05-29-nomograph-dipole/README.md)

## Question

The $m$-isolines of the nomograph,

$$C_m:\quad X = \frac{n^{2m}-n}{n-1},\qquad Y = \frac{\sqrt{(n^2-n^{2m})(n^{2m}-1)}}{n-1},\qquad n>1,$$

bend. **Domain:** $n-1=(|z|^2-1)/(x+1)$, so $n>1$ is exactly $\{x>-1\}\cap\{|z|>1\}$. The unit circle ($n=1$) is its boundary and every $C_m$ starts there. The formulas continue to $0<n<1$ (inside the unit circle, outside the disc $|z+\tfrac12|<\tfrac12$ where $n<0$), where the $C_m$ run into the origin; this session does not use that continuation. Is there a third coordinate $Z(x,y)$ such that the lifted curves $(X, Y, Z(X,Y))$ are "straight" in 3D (geodesics of the graph surface $z = Z(x,y)$) while their orthogonal projection to the $xy$-plane is the existing drawing? Is this possible in the strip $-1<x<0$?

## Results

### 1. Literal straight lines are impossible (`scripts/04`)

An orthogonal, oblique or central projection maps a 3D line to a line. $C_m$ is a line only for $m=\tfrac12$ (the $y$-axis) and $m=1$ (the $x$-axis). Collinearity determinant of the points $n=2,10,1000$: $-0.138,\ -1.173,\ 0,\ 49.7,\ 309.4$ for $m = \tfrac17,\tfrac13,\tfrac12,\tfrac23,\tfrac45$. So the meaningful question is the geodesic one.

### 2. Geodesic condition for a lifted plane curve (`scripts/01`)

Let a plane curve have arclength $s$, signed curvature $\kappa$ and left unit normal $\nu$. Its lift to $z=Z(x,y)$ is a geodesic iff $\det(\mathbf r', \mathbf r'', N)=0$ with $N=(-Z_x,-Z_y,1)$, which reduces to

$$\boxed{\;Z_\nu\,Z_{ss} \;=\; -\,\kappa\,\bigl(1+Z_s^2\bigr)\;}$$

Checked on great circles of the unit sphere (projected ellipses): residual $\sim10^{-14}$.

Reading (banked curve): wherever $\kappa\neq0$, the height along the curve must be strictly convex or concave ($Z_{ss}\ne0$) and the surface must tilt across the curve ($Z_\nu\ne0$). For $Z_{ss}>0$ the surface descends toward the centre of curvature.

### 3. The PDE for the family $C_m$ (`scripts/02`)

Use the coordinates $(t,m)$ with $t=\log n$ and write $P(t,m)=(X,Y)$. Define

$$v=|P_t|,\quad T=P_t/v,\quad \nu = T^{\perp},\quad \kappa=\frac{P_t\times P_{tt}}{v^3},\quad A = P_m\cdot T,\quad B = P_m\cdot\nu .$$

Since $Z_s = Z_t/v$ and $Z_{ss} = (Z_{tt}-Z_t\,v_t/v)/v^2$, the condition becomes an evolution equation in $m$:

$$Z_m \;=\; A\,Z_s \;-\; B\,\kappa\,\frac{1+Z_s^2}{Z_{ss}} .$$

Its linearisation in $Z_{tt}$ has coefficient $B\kappa(1+Z_s^2)/(Z_{ss}^2v^2)$, so the type is set by $\operatorname{sign}(B\kappa)$:

| | $\kappa$ | $B$ | type |
|---|---|---|---|
| $0<m<\tfrac12$ (strip $-1<x<0$) | $<0$ | $<0$ | forward-parabolic in $+m$ |
| $m=\tfrac12$ ($y$-axis) | $0$ | $<0$ | degenerate |
| $\tfrac12<m<1$ | $>0$ | $<0$ | forward-parabolic in $-m$ |

The signs were checked on the grid $n\in[1.01,10^5]$, $m\in[0.05,0.95]$. No $C_m$ has an inflection point (scan up to $n=10^{12}$). Both families bend toward the $y$-axis, and the well-posed marching direction on both sides runs **toward the $y$-axis**. In the strip it starts at the dipole asymptote $x=-1$ (the limit $m\to0$).

**$y$-axis:** there $\kappa=0$, so $Z_\nu Z_{ss}=0$. If $Z_{ss}\neq0$ this means $Z_x=0$ on the axis. With $Z_{ss}$ of one sign on both sides the bank flips across $x=0$, so the axis is a **valley** ($Z_{ss}>0$) or a **ridge** ($Z_{ss}<0$).

### 4. Local existence and freedom

Write the equation as $Z_{ss} = -\kappa(1+Z_s^2)/Z_\nu$, i.e. solved for the second derivative in $t$. Take Cauchy data $(Z, Z_t)$ on any curve transversal to the $C_m$ (an $n$-circle arc, the unit circle), analytic and with $Z_\nu\neq0$. Then Cauchy–Kowalevski gives a unique local analytic solution. That includes the strip $-1<x<0$; nothing special happens there. Locally the solutions carry **two free functions**.

No elementary ansatz works (`scripts/03`). $Z = x^2+y^2,\ \log r,\ n,\ \log n,\ y^2,\ xy$ all leave a nonzero residual on the $C_m$.

### 5. Orthogonality conditions

**Lifted $C_m$ ⟂ lifted $n$-circles is impossible** (`scripts/05`). By the Gauss lemma the $n$-circles would be geodesic parallels: $F=0$ and $E=E(n)$ in the coordinates $(n,m)$, with $E = e+Z_n^2$ and $F = f + Z_nZ_m$, where $e = X_n^2+Y_n^2$ and $f = X_nX_m+Y_nY_m$. Integrability forces

$$h(n) \;=\; e + \frac{e_m P - e_{nm}}{P_m},\qquad P = \frac{2f_n-e_m}{f},$$

to be independent of $m$. It is not: at $n=2$, $h = -0.028,\ 0.010,\ 11.2,\ -6.9$ for $m=0.2,0.35,0.6,0.8$.

**Lifted $C_m$ ⟂ lifted unit circle is compatible, and one free function remains.** Every $C_m$ leaves the unit circle *radially*. Symbolically, the start point is $p_0=(2m-1,\,2\sqrt{m(1-m)})$ and the tangent there is $m\,p_0$ (`scripts/02`). The 3D orthogonality condition $T\cdot c + Z_sZ_c = 0$ (with $c$ the circle tangent) therefore reduces to $Z_s Z_c = 0$:

* $Z_c=0$ (constant height on the circle) gives $Z_\nu = 0$ there, contradicting $Z_\nu Z_{ss}=-\kappa\neq0$. Excluded (except at $m=\tfrac12$).
* $Z_s=0$: **every lift leaves the circle horizontally**. The Cauchy data become $Z|_{\text{circle}}=\varphi$ and $Z_t=0$.

So exactly one free function remains: the height profile $\varphi$ of the start circle. It is constrained by $\varphi'\neq0$ wherever $\kappa\neq0$. On the circle $\nu$ is the counter-clockwise tangent, so $Z_\nu=\varphi'$. The valley picture ($Z_{ss}>0$ on both sides) then requires $\varphi$ to have its **minimum at $(0,1)$** and to increase toward $(\pm1,0)$.

### 6. The unit circle as a level curve (`scripts/08`)

**Smooth graph: impossible at any height.** The curvature of $C_m$ at its start is

$$\kappa_0(m) \;=\; \frac{(2m-1)\sqrt{1-m}}{6\,m^{3/2}},$$

which vanishes only at $m=\tfrac12$. Because the $C_m$ leave the circle radially, $\nu$ is the circle tangent there. A level circle therefore has $Z_\nu=0$, while $Z_\nu Z_{ss}=-\kappa_0(1+Z_s^2)\neq0$. Neither the height value nor any orthogonality assumption enters this argument.

**Vertical rim: formally possible, with a fixed leading profile.** Let the surface be vertical along the circle, $Z = c + a(m)\,w + b(m)\,w^2 + \dots$ with $w=\sqrt{\log n}$. The surface is then smooth in $(w,m)$; as a graph over the plane it has infinite slope at the rim. Expand the geodesic condition $\det(r_w, r_{ww}, r_w\times r_m)=0$ in $w$. The orders $w^0, w^1$ vanish identically, and the next orders give

$$w^2:\; a\,(a-4m^2a') = 0 \;\Rightarrow\; \boxed{\,a(m) = K\,e^{-1/(4m)}\,},\qquad
w^3:\; (4m-5)\,b + 6m^2 b' = 0 \;\Rightarrow\; b(m) = L\,m^{-2/3}e^{-5/(6m)},$$

and order $w^4$ gives a linear first-order ODE for $c(m)$ with a source. Check: $\kappa_g/w^2$ at $w=10^{-2},10^{-3}$ is $3.4\cdot10^{-4},\ 3.4\cdot10^{-6}$ for $a=e^{-1/(4m)}$, $b=0$ ($m=\tfrac15$; similar at $\tfrac13,\tfrac34$), versus $\approx0.40$ for $a=1$.

* The steepness of the rim is not free. Up to scale it is $e^{-1/(4m)}$, flat toward the dipole end ($m\to0$).
* **Structure of the higher orders** (`scripts/09`). Write $Z=c+\sum_k z_k(m)\,w^k$ with $z_1=a$. The order-$w^{k+1}$ equation contains $z_k$ only through
  $$-4m^2 a\,z_k' + p_k(m)\,z_k \;+\;(\text{source from } z_1,\dots,z_{k-1}) = 0,$$
  and no higher coefficient. Here $p_2=-\tfrac23(4m-5)a$, $p_3=4\bigl((1-2m)a+3m^2a'\bigr)$, $p_4=4\bigl((1-4m)a+8m^2a'\bigr)$. So the equations are solved one after another, and each step adds one integration constant (homogeneous solutions $z_2\sim m^{-2/3}e^{-5/(6m)}$, $z_3\sim m^{-2}e^{-7/(4m)}$, $z_4\sim m^{-4}e^{-3/m}$, $z_5\sim m^{-20/3}e^{-55/(12m)}$).
* **Two roles.** The higher orders are corrections: the exact solution needs all of them. Truncating after $z_1$ leaves $\kappa_g=O(w^4)$; truncating after $z_1,\dots,z_4$ leaves $\kappa_g=O(w^6)$ ($m=\tfrac13$, $w=10^{-1},10^{-2},10^{-3}$: $5.9\cdot10^{-7},\ 6.0\cdot10^{-13},\ 6.0\cdot10^{-19}$). The constants $K, L, \dots$ label different solutions. The homogeneous solutions do not vanish at $m=\tfrac12$, so formally the family corresponds to a free height profile $Z(w)$ along the lift of the $y$-axis.
* **Mirror-symmetric choice.** All even coefficients can be set to zero: with $z_2=0$ the $z_4$ equation has no source. The surface below the rim is then the mirror image of the one above (like a catenoid about its throat).
* **Caveat.** The forced part of $z_3$ is $\tfrac{m}{9}e^{-1/(4m)}-\tfrac{m^2}{3}e^{+1/(4m)}$. Relative to $z_1$ it grows like $e^{1/(2m)}$, so the range of $w$ where the series is useful shrinks to zero as $m\to0$.
* **Convergence test** (`scripts/11`; numeric series arithmetic, validated against the symbolic orders up to 15). In general the order-$k$ homogeneous mode is $h_k=m^{-k(k-1)/3}e^{-k(2k+1)/(12m)}$ (symbolically checked to $k=15$). Relative to $m=\tfrac12$ it decays like a Gaussian in $k$ on both sides, so the lifted $y$-axis is the natural place to fix the free constants. Results to order 23, root test $|z_k|^{1/k}$ at $k=7,11,15,19,23$:
  * $z_k(\tfrac12)=0$ (height along the $y$-axis $=e^{-1/2}\sqrt{\log n}$): $m=0.4$: $0.33,\,0.28,\,0.43,\,0.42,\,0.50$; $m=0.8$: $0.61,\,0.57,\,0.57,\,0.66,\,0.72$. Partial sums at $(w,m)=(1,0.8)$ for $K=9,13,17,21$: $0.54317,\,0.54176,\,0.54144,\,0.54130$, settling. At $(1.5,0.4)$ and $(1.2,0.9)$ they oscillate in the third and second digit.
  * $z_k(\tfrac12)=0.3^k$ (data radius $3.3$): the root test rises faster ($0.59\to0.88$ at $m=0.8$) and the partial sums at $w=1$ drift ($0.595\to0.614$).
  * $z_k(\tfrac12)=1$ (data radius $1$): divergent at $w=1$ already for $K\le15$ (partial sums $108,\,-7385$).

  Verdict: inconclusive. At $K=23$ the root test is still rising for every normalisation. This fits either a finite radius not yet resolved (roughly $1.4$–$2$ in $w$) or a divergent (Gevrey-type) formal series. In practice the truncated series is usable for $w\lesssim1$ ($n\lesssim e$) and $m\lesssim0.8$.
* The vertical rim needs the unit circle to be the boundary of the domain. Its second sheet ($w<0$) folds back over the exterior and does not enter $0<n<1$. On the extended nomograph the smooth-graph impossibility above is the relevant result.
* A vertical rim automatically makes every lift orthogonal to the lifted circle (vertical tangent vs horizontal circle), so this branch is compatible with §5 as well.

## Open

* **Global existence** on the whole strip $n>1,\ 0<m<\tfrac12$, and the matching across the $y$-axis. A method-of-lines march in $m$ (`scripts/06`, backward Euler + Newton, initial profile $\lambda s^2$ on $C_{0.05}$, $t\in[0.05,3]$) was tried with three boundary-condition types and $\lambda\in\{0.1,1,10\}$. Every run lost the sign of $Z_{ss}$ at the far boundary ($t\approx2.6$–$3$): immediately for Dirichlet/Neumann and $\lambda y^2/2$ data, and at $m\approx0.27$ for extrapolation BCs. The type of the equation allows $Z_{ss}$ to lose its sign: the model equation for $w=Z_{ss}$ is $w_m \sim (w_s/w^2)_s$ (superfast diffusion), and that can lose positivity through boundary flux. The runs therefore cannot separate a boundary-data artefact from a real global obstruction.
* Whether the single remaining function $\varphi$ is pinned down by global regularity (e.g. a smooth valley along the whole $y$-axis).
* Convergence of the vertical-rim series (§6): to order 23 inconclusive (root test still rising); its continuation away from the rim.

## Side result: the 2026-05-29 speculative direction under today's gate check (`scripts/07`)

Direction: "monopole at $z_0\neq0$, dipole at $z_1\neq-1$". Up to similarity there are only two cases. A tilted dipole is the same as an off-axis monopole after a rotation.

* **Monopole on the dipole axis**, $z_0=a$. The power of $a$ with respect to the $n$-circle is $-(1+a)(n-a)$, so the $m=\tfrac12$ locus is the straight line $x=a$ and the base reading becomes $(1+a)(n-a)$. This is an affine reparametrisation of $n$, i.e. the same nomograph.
* **Monopole off the axis.** The $m=\tfrac12$ locus (endpoints of the chord through $z_0$ perpendicular to $z_0c_n$) is no longer straight: collinearity determinant $-3.15$ for $z_0=(0,0.3)$ and $-5.25$ for $z_0=(0.2,0.5)$, versus $0$ on the axis. This destroys the one classically constructible piece, the mean proportional.

In both cases the "exponent" $m=\log|z-z_0|/\log n$ is defined as a ratio of logarithms, so every configuration produces *some* exponent family by construction (tautology). **Verdict: rejected** (dimension relevance + tautology check).

## Side result: the nomograph point as a complex number

With $t=\log n$ and $r=n^m$ the point is

$$z = X+iY = \frac{r^2-n+i\sqrt{(n^2-r^2)(r^2-1)}}{n-1},\qquad |z| = r .$$

In the chart $s=t+im$ one has $|e^{s}|=n$ and $|e^{-is^2}|=e^{2mt}=|z|^2$, but $s\mapsto z$ is not holomorphic.

**Isotropic reading.** With $z=X+iY$ and $w=X-iY$, the two circles read $zw=n^{2m}$ ($|z|$-circle) and $z+w=2X$ (the $n$-circle, via the power $-n$ of the origin). So $z,w$ are the roots of

$$\zeta^2 - 2X\,\zeta + n^{2m} = 0 .$$

For $0<m<1$ the roots are conjugate and give the intersection point and its mirror image. For $m$ outside $(0,1)$ the circles do not meet. The roots are then real: they are the **Poncelet limit points** of the pencil spanned by the two circles, the pair on the $x$-axis inverse with respect to both.

Example: $n=1/t$, $m=-\tfrac12$ gives $X=-(1+t)$ and $Y=\pm i\sqrt{1+t+t^2}$ (imaginary). The limit points are $\zeta=-(1+t)\mp\sqrt{1+t+t^2}$, the roots of $\zeta^2+2(1+t)\zeta+t=0$. Both inversion conditions were checked exactly at $t=\tfrac12$. The real-coordinate sum $X+Y=-(1+t)\pm i\sqrt{1+t+t^2}$ mixes the two readings. The sign depends on the branch of the square root: $-i$ for $t>1$, $+i$ for $t<1$.

**The pairing $(n,m)\mapsto(1/n,-m)$** keeps the value $r=n^m$; in the log chart it is $\eta\mapsto-\eta$. Write $X(n)=(r^2-n)/(n-1)$; the chord $x=X(n)$ is the radical axis of $|z|=r$ and $C_n$. Then

$$X(n)+X(1/n) = -(1+r^2),$$

so the pairing reflects the radical axis about $x=-(1+r^2)/2$. That line is the radical axis of $|z|=r$ and the point circle at the dipole $-1$. Example $r^2=7$: `sol[1/2, 7]` has $X=0$ and $(z,w)=(i\sqrt7,-i\sqrt7)$, the real intersection. `sol[-1/2, 1/7]` has $X=-8$ and $(z,w)=(-8-\sqrt{57},-8+\sqrt{57})$, the limit points. Both satisfy $zw=7$, i.e. they lie on the same complexified circle, in its two real forms: the circle ($w=\bar z$) and the hyperbola ($z,w\in\mathbb R$). On the line $\xi=\log r$ of the log chart the real intersection occurs for $\eta>\xi$ ($0<m<1$). The switch to limit points is at $\eta=\xi$ ($m=1$), where $C_n$ touches $|z|=r$ at $z=n$.

## Side result: recursive base substitution $n\to\sqrt n$

The relation $|z| = n^m = (\sqrt n)^{2m}$ says that the point of $C_m$ on the $n$-circle and the point of $C_{2m}$ on the $\sqrt n$-circle lie on the same circle $|z|=\rho$. This defines a fixed plane map

$$T:\ \bigl(z\in n\text{-circle},\ |z|=\rho\bigr)\ \mapsto\ \bigl(z'\in\sqrt n\text{-circle},\ |z'|=\rho\bigr),\qquad T(C_m)=C_{2m}\quad(m\le\tfrac12).$$

$T$ slides points along circles about the origin and fixes the unit circle pointwise ($n=1$). Each step is compass-and-straightedge: $\sqrt n$ is the $y$-axis intersection, then one draws a circle and intersects. Iterating $T^{-1}$ sends $C_m\to C_{m/2}\to\dots\to C_0$, toward the dipole asymptote $x=-1$.

Verdict: **substitution, no new geometry.**

* In the chart $(\xi,\eta)=(\log|z|,\log n)$, $T$ is the linear scaling $(\xi,\eta)\mapsto(\xi,\eta/2)$, i.e. $(a^b)^c=a^{bc}$.
* Its constructive content is the known dyadic construction ($q=2^k$, parent README). Products of constructed lengths add exponents, so for generic $n$ the reachable exponents are exactly the dyadic rationals.
* Odd $q$ stays out of reach (Wantzel): every step is a degree-2 extension.

## Scripts

| Script | Content |
|---|---|
| `01-geodesic-condition-sphere.wl` | boxed geodesic condition on sphere great circles |
| `02-curvature-sign-and-type.wl` | signs of $\kappa$ and $B$, inflection scan, radial start on the unit circle |
| `03-ansatz-residuals.wl` | elementary ansätze fail |
| `04-straight-lift-impossible.wl` | collinearity determinants |
| `05-orthogonal-to-n-circles.wl` | $h(n,m)$ is not $m$-independent |
| `06-march-attempt.wl` | global march (negative/inconclusive), usage in header |
| `07-gate-check-offaxis-monopole.wl` | on-/off-axis monopole, $m=\tfrac12$ locus |
| `08-level-unit-circle.wl` | $\kappa_0(m)$, vertical-rim series, $\kappa_g$ check |
| `09-rim-series-orders.wl` | order-by-order structure, homogeneous solutions, truncation residuals |
| `10-rim-surface-plot.wl` | copy-paste block: rim surface (`ParametricPlot3D`) and its contours, `figures/rim-surface-*.png` |
| `11-rim-series-convergence.wl` | numeric series arithmetic to high order, root test, partial sums |
| `12-symmetries-figure.wl` | figures for `symmetries.tex` |

Companion note: `symmetries.tex` (compile locally; PDF not tracked) — the real-point / limit-point picture, the symmetries $S_0,S_1,S_2,T$ and the 7/11 occurrences.
