# Does x → −x in `losf` have a geometric role in the nomograph?

**Date:** 6 October 2026
**Context:** `NestList[4(1+#^2)&, 0, n]` with $4(1+x^2)=\mathrm{losf}(x)+\mathrm{losf}(-x)$, where
$\mathrm{losf}(x)=Q_-(x)=Q(1/x,-\tfrac12)=2x^2+3x+2$ from
`../2026-10-05-nomograph-geodesic-lift/symmetries.tex`.
Notation there: $Q=2X^2-r^2$, chord $X=(r^2-n)/(n-1)$, $r=n^m$.

Done before this file (not pre-registered, recorded for completeness):
- $a_{n+1}=1+a_n^2$, $a_0=0$ (A003095): $a_n=\lfloor k^{2^{n-1}}\rfloor$, $k=1.50283680104975649975\ldots$ (Aho–Sloane), checked $n\le13$ at 5000 digits.
- $y_{n+1}=4(1+y_n^2)$, $y_0=0$: $y_n=\lfloor K^{2^n}/4\rfloor$, $K=4.06119614292169440039\ldots$, checked $n\le11$. $z=4y$ gives $z\mapsto z^2+16$; $\log\log(4y_n)$ is linear from the start, $\log\log y_n$ only asymptotically (dilation centre at $y=1/4$).

## Pre-registered hypotheses

*(Statuses below were written before the search; the original 🤔 tags were replaced by the results.)*

The flip $x\to-x$ sends the los configuration $(n,r^2)=(1/x,\,x)$ to $(-1/x,\,-x)$: the
$n$-circle stays real, while $S_r$ becomes the imaginary circle $x^2+y^2=-x$ when $x>0$.

### H1: no point transformation realises the flip — 🤔 → ✅
**Prediction:** no Möbius or anti-Möbius map of the plane sends the los configuration to the flipped one.
**Reason:** point maps send non-empty point sets to non-empty ones, and $S_r$ with $r^2<0$ has no real points.
**Confirm:** the argument holds. **Falsify:** an explicit map.

### H2: losf(−x) has no real nomograph realisation for x > 0 — 🤔 → ❌
**Search:** $n=(ax+b)/(cx+d)$ with $a,b,c,d\in\{-3,\dots,3\}$, $ad-bc\ne0$, and $m\in\{\pm\tfrac12,\pm1,\pm\tfrac32,\pm2\}$ (so that $r^2=n^{2m}$ is rational in $x$). Record every $(n,m)$ with $Q\equiv 2x^2-3x+2$.
**Prediction:** every hit has $n<0$ or $r^2<0$ on all of $x>0$, so it is real only on $x<0$.
**Falsify:** a hit with $n>1$ or $0<n<1$, $r^2>0$, on some interval of $x>0$.
**Consequence if confirmed:** in the sum $\mathrm{losf}(x)+\mathrm{losf}(-x)$, exactly one of the two configurations is real for every $x\ne0$.

### H3: 4(1+x²) is not the Q of a single configuration — 🤔 (low confidence) → ✅
**Search:** as in H2, targets $\lambda(1+x^2)$ for $\lambda\in\{\tfrac12,1,2,4\}$.
**Prediction:** no hit. **Falsify:** any hit; then also check whether it is real for $x>0$.

### H4: the flip plays no role in the dynamics — ✅ PROVEN (trivial)
$f(y)=4(1+y^2)$ is even, so $f(-y)=f(y)$ and the orbit forgets the sign after one step. This is the universal $z\to-z$ symmetry of $z^2+c$, not something the nomograph adds.

## Results

Script: `scripts/realisation-search.wl` (1008 distinct Möbius $n(x)$, 8 values of $m$, exact `Together` comparison).
Positive control: $\mathrm{losf}(x)$ is found at $n=1/x$, $m=-\tfrac12$.
A first run that compared values at sample points missed one hit, because $x=5/2$ gives $n=1$ (singular chord). Hence the exact comparison.

**Key identity.** On the isoline $m=-\tfrac12$ we have $r^2=1/n$, $X=-(1+1/n)$, and
$$Q(n,-\tfrac12)=\mathrm{losf}(1/n).$$
So every hit on this isoline is a preimage of a value of the parabola $\mathrm{losf}(u)=2u^2+3u+2$ (axis $u=-\tfrac34$, minimum $\tfrac78$). The two preimages are related by $u\leftrightarrow-\tfrac32-u$.

| target | $n$ | $m$ | $r^2$ | real for $x>0$ |
|---|---|---|---|---|
| losf(x) | $1/x$ | $-\tfrac12$ | $x$ | all $x\ne1$ (control) |
| losf(x) | $-2/(2x+3)$ | $-\tfrac12$ | $-(2x+3)/2$ | never |
| losf(−x) | $-1/x$ | $-\tfrac12$ | $-x$ | never |
| losf(−x) | $2/(2x-3)$ | $-\tfrac12$ | $(2x-3)/2$ | $x>\tfrac32$, $x\ne\tfrac52$ |
| $\lambda(1+x^2)$, $\lambda\in\{\tfrac12,1,2,4\}$ | — | — | — | no hit |

### H1: ✅ CONFIRMED (argument)
The flipped $S_r$ has no real points for $x>0$, so no point map produces it.

### H2: ❌ FALSIFIED (but only through the parabola's second root)
$\mathrm{losf}(-x)=\mathrm{losf}(x-\tfrac32)=Q\bigl(\tfrac{2}{2x-3},-\tfrac12\bigr)$ is a real configuration for $x>\tfrac32$.
It is not one of the symmetries $S_0,S_1,S_2,T$. It is the reflection $u\to-\tfrac32-u$ about the axis of the parabola $Q=\mathrm{losf}(1/n)$ along the isoline. On $0<x\le\tfrac32$ we have $\mathrm{losf}(-x)\le2$, while real points of the isoline give $Q=\mathrm{losf}(u)>2$ for $u>0$. In that range no realisation exists in the searched family.
The predicted consequence ("exactly one of the two configurations is real for every $x\ne0$") is therefore false for $x>\tfrac32$. For $x>\tfrac32$:
$$4(1+x^2)=Q\bigl(\tfrac1x,-\tfrac12\bigr)+Q\bigl(\tfrac{2}{2x-3},-\tfrac12\bigr),$$
a sum over two real configurations on the same isoline. Every iterate $y_n\ge4$ ($n\ge1$) is in this range.
**Assessment:** the pairing is not a symmetry of the planar circle configuration (not one of $S_0,S_1,S_2,T$), but it is geometric one dimension up (verified symbolically, `scripts/saddle-lift.wl`):
- **Saddle lift.** Lift the points of `sol` onto $z=x^2-y^2$. Real points $(X,\pm Y)$ both sit at height $X^2-Y^2=Q$. Limit points $L_{1,2}$ lie on the section $z=x^2$, and the midpoint of their chord is $(X,0,Q)$, since $(L_1^2+L_2^2)/2=Q$ and $(L_1+L_2)/2=X$. So $Q$ is the height of the midpoint of the lifted pair, i.e. the second power sum of the roots of $\zeta^2-2X\zeta+r^2$.
- **Midpoint parabola.** On $m=-\tfrac12$ all configurations have limit points ($X^2-r^2=1+u+u^2>0$). The midpoints trace the parabola $Q=2X^2+X+1$, $X=-(1+u)$, in the plane $y=0$.
- **Two reflections give a translation.** The flip $x\to-x$ reflects the chord about the dipole point: $X(-u)+X(u)=-2$. The second root reflects it about the axis of the midpoint parabola: $X(-\tfrac32-u)+X(u)=-\tfrac12$. Their composition is the translation by $\tfrac32$, which is why $\mathrm{losf}(-x)=\mathrm{losf}(x-\tfrac32)$.

Caveats: the saddle lift works for any pair of points. The axis $X=-\tfrac14$ corresponds to $u=-\tfrac34$, $n=-\tfrac43$, a non-real configuration, so the axis reflection sends every real configuration ($u>0$) to a non-real one ($u'<-\tfrac32$). No dynamics: the iteration is still $z\mapsto z^2+16$.

### H3: ✅ CONFIRMED within the search space
No single configuration gives $\lambda(1+x^2)$. Not checked: non-Möbius $n(x)$, or $m$ with $2m\notin\{\pm1,\dots,\pm4\}$.

### Verdict
The flip $x\to-x$ has no geometric role in the nomograph. It produces an imaginary circle (H1), and the only real realisation of $\mathrm{losf}(-x)$ is the second root of a quadratic (H2). Nothing here touches the iteration, which is $z\mapsto z^2+16$ with the Böttcher/Aho–Sloane form above.

## Follow-up: is {7/8, 5/8} related to the CircFunctions offsets {7/4, 5/4}?

Jan's observation: the minimum of $\mathrm{losf}$ is $7/8$, and $3/2-7/8=5/8$, where $3/2$ is the constant of the reflection $u\leftrightarrow-\tfrac32-u$. Doubled, $\{7/8,5/8\}$ gives the two possible `CircFunctions` multiplication offsets $\{7/4,5/4\}$ (diagonal phase classes mod $\pi$, see `../2025-12-07-circ-hartley-exploration/README.md`).
A related observation (Claude): the axis is $u=-3/4\equiv5/4$ and, in the chord coordinate, $X=-1/4\equiv7/4\pmod 2$.

### H5: coincidence of small dyadic rationals — 🤔 → ✅
**Mechanism check (before computing):** losf comes from $Q=2(1+u)^2-u$. The $7$ in $7/8$ is the discriminant $3^2-4\cdot2\cdot2$. The $7$ in $7/4$ is the representative of the phase $-1/4 \pmod 2$. The only angle in the nomograph is $Q=r^2\cos2\theta$ at real points. On the isoline $m=-\tfrac12$ there are none ($X^2-r^2=1+u+u^2>0$), so this parabola has no angle to compare with a Circ phase.
**Base-rate test:** parabolas $au^2+bu+c$ with $a\in\{1,\dots,4\}$, $b,c\in\{-8,\dots,8\}$, $b\ne0$. Invariants $V=\{v,s,m\}$ (axis $v=-b/2a$, reflection constant $s=-b/a$, minimum $m$). Menu $M=\{k\,w : w\in V\cup\{x\pm y: x,y\in V\},\ k\in\{\tfrac12,1,2\}\}$ with signs. A parabola "hits" when $M$ contains both $5/4$ and $7/4$ (a) exactly, or (b) mod 2.
**Prediction:** hit rate (b) $\ge10\%$, so the match is explained by the look-elsewhere effect.
**Falsify:** hit rate (b) $<2\%$, with losf among the hits. Then look for a mechanism.

### H5 result: ✅ CONFIRMED (coincidence)
Script: `scripts/circ-offset-base-rate.wl`, 1088 parabolas.

| event | all $a$ | $a=2$ (as losf) |
|---|---|---|
| (a) exact hit | 8.1 % | 10.3 % |
| (b) hit mod 2 | 64 % | 75 % |

losf hits under both rules. Mod 2, every pair of odd quarters ($\{1/4,3/4\}$, $\{1/4,5/4\}$, $\{3/4,7/4\}$) is hit at the same 64 %, so $\{5/4,7/4\}$ is not special. Controls: $\{1/3,2/3\}$ is hit at 18 %, $\{1/5,2/5\}$ never. The rate measures the denominators $2^k$ forced by $a=2$, not the Circ offsets.
Sign detail: the reflection of losf is about $-3/4$ and sends $7/8\mapsto-19/8$. The value $5/8=3/2-7/8$ comes from reflecting about $+3/4$, which is not a symmetry of the parabola. The menu allows both signs, so this is already counted in the base rate.

## Follow-up: which map sends the Circ circle onto the losf parabola?

No affine map does this: the circle misses the line at infinity, the parabola is tangent to it. A projective map must send one tangent line of the circle, at a point $T$, to the line at infinity. Example (script `scripts/circle-to-parabola.wl`), stereographic projection from $T=(0,-1)$ followed by an affine map:
$$(x,y)\mapsto\Bigl(-\tfrac34+\lambda\frac{x}{1+y},\ \tfrac78+2\lambda^2\frac{1-y}{1+y}\Bigr),\qquad u(t)=-\tfrac34-\lambda\tan\!\bigl(\tfrac{\pi t}{2}+\tfrac{5\pi}{8}\bigr)$$
in the Circ parameter ($\kappa[t]$ at angle $\pi(t+7/4)$). The maps form a 3-parameter family ($T$, $\lambda$, and the choice of which point goes to the vertex).
- **Halving is real but gauge-dependent.** The half-angle tangent halves Circ phases, so a $T$ on the Circ grid ($t\in\tfrac14\mathbb Z$) gives a phase constant in $\tfrac18\mathbb Z$. Each eighth $0,\tfrac18,\dots,\tfrac78$ occurs for some grid $T$; the $5\pi/8$ above comes from choosing $T=(0,-1)$.
- **The value 7/8 is not reachable.** It is the vertex height above the line $Q=0$ in the target's units. Scaling $Q$ changes it, and the circle side has no counterpart of that line. No map from the circle determines it.
- **The symmetries do not transfer.** Circ dual $t\to-t$ composed with conjugation $t\to\tfrac12-t$ gives $t\to t-\tfrac12$, a rotation of order 4. On the parabola, the flip $u\to-u$ (centre at infinity in direction $(1,3)$, fixed points $0,\infty$) composed with the axis reflection (centre at horizontal infinity) gives the translation $u\to u-\tfrac32$, of infinite order. A projective conjugacy preserves order, so no map sends one pair to the other (elliptic vs parabolic).

## Follow-up: a translation as a rotation about a point at infinity

Question (Jan): can a translation be understood as a rotation whose centre is at infinity, and can this be formalised?

### H6: the centre of a product of two involutions is the pole of the line of centres — 🤔 → ✅ (classical)
Let $C$ be a non-degenerate conic, and let $\sigma_1,\sigma_2$ be the involutions on $C$ with centres $P_1\ne P_2$ (projective points off $C$, ideal points allowed): $\sigma_i$ sends $A\in C$ to the second intersection of line $P_iA$ with $C$. Let $\ell=P_1P_2$ and $O$ its pole with respect to $C$.
**Prediction:** $\sigma_2\sigma_1$, as a Möbius map of $C\cong\mathbb P^1$, is
- elliptic (a rotation) iff $\ell$ misses $C$ ($O$ inside),
- parabolic (a "rotation about a point of $C$") iff $\ell$ is tangent to $C$ ($O\in C$),
- hyperbolic iff $\ell$ is secant ($O$ outside).

**Test:** random rational centres (finite and ideal) for the unit circle and for the losf parabola. Compare the sign of $\operatorname{tr}^2-4\det$ of the composed map with the sign of the discriminant of $\ell\cap C$. Include the two cases from this session: Circ reflections (centres on the line at infinity, circle) and flip + axis reflection (centres $(1{:}3{:}0)$ and $(1{:}0{:}0)$, parabola).
**Confirm:** 100 % agreement. **Falsify:** any mismatch.

### H6 result: ✅ CONFIRMED (classical, not new)
Script: `scripts/involution-trichotomy.wl`.
- **Random centres:** 3758 non-degenerate cases (circle and parabola, finite and ideal centres). 3758 agree, 0 mismatches. Split: 2450 elliptic, 235 parabolic, 1073 hyperbolic.
- **Centres placed on a tangent:** 238 of 238 parabolic.
- **Session cases:** Circ dual ∘ conjugation (centres $(1{:}0{:}0)$, $(1{:}1{:}0)$, circle) is elliptic. Flip ∘ axis reflection (centres $(1{:}3{:}0)$, $(1{:}0{:}0)$, parabola) is parabolic, with product $u\mapsto u-\tfrac32$.
- **Euclidean limit:** the rotation $z\mapsto c+e^{i\theta}(z-c)$ with $c=id/\theta$ tends to $z\mapsto z+d$ as $\theta\to0$. The centre escapes to infinity while the angle shrinks, and their product stays fixed.

**Formal statement.** Take $C$ as the absolute of a Cayley–Klein geometry (inside of $C$ = Klein model of the hyperbolic plane). Then $\sigma_2\sigma_1$ is a rotation about the pole $O$ of $\ell=P_1P_2$:
- $O$ inside $C$: an ordinary rotation (elliptic). The Circ case: $O$ is the centre of the circle.
- $O\in C$: a limit rotation about an ideal point (parabolic). The losf parabola: $O$ is the parabola's point at infinity on its axis.
- $O$ outside $C$: a rotation about an ultra-ideal point, which is a translation along the polar $\ell$ (hyperbolic).

So "a translation is a rotation about a point at infinity" holds exactly in this sense. The parabolic case is the limit where the two fixed points $\ell\cap C$ merge. This is textbook projective/hyperbolic geometry. What the session adds is only the identification of which case our two involutions fall into.

## Follow-up: parabola, tangent line and circle in one picture (link to 2026-04-04)

Jan's construction: the losf parabola $y=\tfrac78+2(x+\tfrac34)^2$, its vertex tangent $y=\tfrac78$, and the unit circle centred at $(-\tfrac34,-\tfrac18)$, tangent to the line at the vertex $P$. Parametrised by `circ[t]` $=\alpha\kappa\rho[t]+(-\tfrac34,-\tfrac18)$ (circle point at angle $2\pi/t$), `line[t]`, `para[t]` (horizontal offset $t$ from $P$), with `input[t]` $=4/(1+4t)$.
In 2026-04-04 (`successor-ellipse-interpretation.md`) the three regimes lived on different curves for different seeds, and the parabolic case had no parabola (a point or a line).
Questions: other parabolas? Is the construction essentially translation invariant?

### Pre-registered predictions — 🤔 → H7 ✅ (translation) / ❌ (similarity), H8 ✅, H9 ✅
- **H7 (translation and scale).** In vertex coordinates $(X,Y)=(x-h,\,y-k)$ the triple depends only on $a$ (parabola $Y=aX^2$) and the radius $R$, and under similarity only on $aR$. `input` depends only on where $P$ sits on the circle (a quarter turn from the Circ start), not on $a$, $h$, $k$. **Falsify:** any dependence of `trip` minus the vertex on $h,k$.
- **H8 (rationality is trivial on the circle).** `circ[input[t]]` is at angle $\tfrac\pi2+2\pi t$, so at integer $t$ it is always $P$. By Niven, the uniformly moving circle point is rational only for $t\in\tfrac14\mathbb Z$. **Falsify:** a rational circle point at some $t\notin\tfrac14\mathbb Z$ (test $t=p/q$, $q\le12$).
- **H9 (one pencil contains all types).** The pencil $\lambda(Y-aX^2)+\mu(X^2+Y^2+2RY)$ contains the parabola ($\mu=0$), the circle ($\lambda=0$), and at $\mu=a\lambda$ the line pair $Y\,(Y+\tfrac{1+2aR}{a})=0$, which includes the tangent line. For $0<\mu/\lambda<a$ the members are hyperbolas, otherwise ellipses. So one family runs ellipse → circle → ellipse → parabola → hyperbolas → parallel line pair → ellipse. **Falsify:** a different type sequence, for any $a,R>0$.

### Results (script `scripts/parabola-line-circle.wl`)
- **H7 translation: ✅.** `trip` minus the vertex is independent of $(h,k)$ (exact). With $(h,k,a,R)=(-\tfrac34,\tfrac78,2,1)$ it reproduces Jan's `trip` exactly. Rationality needs only a rational vertex.
- **H7 similarity: ❌ (prediction wrong).** The parabola is the vertical lift $Y=aX^2$ of the line, so $a$ enters nowhere in the coupling. But the coupling ties a length to an angle: the line offset $u$ corresponds to the circle angle $2\pi/u$ ($u$ = order of the root of unity $\rho[u]$). Scaling the picture by $s$ moves the line point to $su$ while the angle stays $2\pi/u$. The construction therefore fixes a unit of length (here $R=1$), and `input` $=4/(1+4t)$ is the quarter-turn offset that puts $t=0$ at $P$.
- **H8: ✅.** `circ[input[t]]` is at angle $\tfrac\pi2+2\pi t$. At integer $t$ it is always $P=(-\tfrac34,\tfrac78)$ (checked $t=-2..3$). For $t=p/q$, $q\le12$, the circle point is rational only for $t\in\{0,\tfrac14,\tfrac12,\tfrac34\}$ (Niven). Uniform speed and rationality exclude each other on the circle. The rational parametrisation is the stereographic one ($\tan$ of the half angle), which is not uniform.
- **H9: ✅.** The degenerate member at $\mu=a\lambda$ is $Y\,(1+2aR+aY)=0$: the tangent line plus the parallel $y=k-\tfrac{1+2aR}{a}$ ($y=-\tfrac{13}{8}$ for Jan's numbers). The cyclic type order is parabola → hyperbolas → line pair → ellipses (circle among them) → parabola. Checked for $a=2,R=1$ and 30 random rational $(a,R)$. The two parabolic-type members (true parabola, parallel line pair) separate the hyperbolic arc from the elliptic arc. This is classical pencil theory: the type is the sign of the quadratic-part discriminant, which is quadratic in the pencil parameter.

**Assessment.** Compared with 2026-04-04, the gain is a single family of conics containing all three types. The family is the pencil of conics tangent to the successor line at $P$, and the line itself is a component of one degenerate member. In April's concentric pencil $x^2-2cxy+y^2$ both parabolic members were line pairs. Here one of them is a true parabola, because the members share a point of contact instead of a centre. The parametrisation `trip` does not carry the unification: its circle↔line coupling ($u\leftrightarrow$ angle $2\pi/u$) is April's $q\leftrightarrow\cos(\pi/q)$ map, not a projective correspondence, and no hyperbola appears in it.

## Follow-up: successor on the pencil

Developed in [pencil-successor.md](pencil-successor.md), typeset as `pencil-successor.tex` (OpTeX, 7 pages after the mod-$p$ section below; figure `figures/pencil-orbits.pdf` from `scripts/pencil-figure.wl`): one rational coordinate (the slope from $P$) and one law $m_1\otimes m_2=(m_1+m_2)/(1-\varepsilon m_1m_2)$, $\varepsilon=s/(s-a)$, on every member of the pencil. The successor $(1+g\,i_\varepsilon)^k$ rotates on ellipses, counts on the parabola and grows on hyperbolas; its $q$-part is the Lucas sequence $U_k(2,1+\varepsilon g^2)$. Classical reading: group law of a conic, Yaglom's complex/dual/split-complex numbers, Inönü–Wigner contraction along the pencil.

## Follow-up: the pencil over $\mathbb F_p$ (the gap the notes left)

The notes end with "periods modulo primes and the Wagstaff structure of the April session are not reinterpreted here". Discussion (Jan, Claude): is the pencil a lens only, or does it make a recorded open question answerable? The candidate is the open direction at the end of `../2026-04-04-algebraic-sine-successor/orbit-period-wagstaff.md`: period $p$ arises on the parabola by unipotence and on the period-$p$ ellipse by $M^p=-I$; can the degeneration $c\to1$ transfer information between the two? In the pencil, $c\to1$ is $\varepsilon\to0$, and the period-$p$ members for the step $g$ sit at $\varepsilon g^2=\tan^2(j\pi/p)$.

### Pre-registered hypotheses — 🤔 (stated before computing)

*Recorded run: `scripts/pencil-mod-p.wl`, results in the next commit. An exploratory scratch run of the same checks preceded this commit; the predictions below were written down in the discussion before it.*

- **H10 (one formula for the period mod $p$).** Over any field the group of a member is the conic minus its points at infinity, and a member has $1+\chi(-\varepsilon)$ of them, where $\chi$ is $+1$, $0$, $-1$ for a nonzero square, zero, a nonsquare. Over $\mathbb R$ this is $0,1,2$ for ellipse, parabola, hyperbola. **Prediction:** for an odd prime $p$ not dividing the denominators of $\varepsilon,g$, with $g\not\equiv0$ and $1+\varepsilon g^2\not\equiv0$, the projective period of $(1+g\,i_\varepsilon)^k$ mod $p$ divides $p-\chi(-\varepsilon)$ (Legendre, $\chi(0)=0$), and equals $p$ when $p\mid\varepsilon$. This would absorb April's splitting rule ($p\mp1$), the unipotent period $p$ and the list of excluded primes into one expression. **Confirm:** all of $\ge500$ random $(\varepsilon,g,p)$. **Falsify:** one case.
- **H11 (the period-$p$ members are the parabola mod $p$).** **Prediction:** the minimal polynomial of $\tau_p=\tan^2(\pi/p)$ is Eisenstein at $p$ with constant term $\pm p$, for $p=3,\dots,31$, so $\tau_p$ generates the prime $\mathfrak p$ above $p$ in $\mathbb Q(\cos2\pi/p)$ and $U_k(2,1+\tau_p)\equiv k\pmod{\mathfrak p}$ (checked for $p=7$, $k\le14$). Then the elliptic and the parabolic mechanism for period $p$ are one mechanism read in characteristic $0$ and $p$, which answers the April question. **Falsify:** one $p$ with a non-Eisenstein polynomial. If confirmed, a proof via $(1-\zeta)$ and the unit $1+\zeta$ goes into the notes.
- **H12 (Pell on the hyperbola).** **Prediction:** on $\varepsilon=-D$ with step $g=y_1/x_1$ from the fundamental solution of $x^2-Dy^2=1$, the orbit is $m_k=y_k/x_k$ with $x_k+y_k\sqrt D=(x_1+y_1\sqrt D)^k$, and $N=1+\varepsilon g^2=1/x_1^2$. Checked for $D\in\{2,3,5,6,7,13,61\}$. Dictionary only: the hyperbolic arc carries the project's Pell/Egypt-sqrt convergents in the pencil's own coordinate.
- **H13 (rational periodic members).** **Prediction:** rational $\varepsilon g^2=r/s$, $r,s\le12$, gives a periodic projective orbit ($q_k=0$ for some $k\le60$) only for $\varepsilon g^2\in\{1,3,\tfrac13\}$, with periods $4,3,6$. Reason: $\cos2\theta=(1-\varepsilon g^2)/(1+\varepsilon g^2)$ is rational, so Niven leaves $2\theta\in\{\pi/2,\pi/3,2\pi/3\}$ (crystallographic restriction). Extends S4 from the circle to the pencil. **Falsify:** any other rational value with a periodic orbit.

### Results — all ✅ (script `scripts/pencil-mod-p.wl`; proofs in `pencil-successor.tex`, section 7)

- **H10 ✅.** 579 random cases, $p\le281$: every projective period divides $p-\chi(-\varepsilon)$. Split: 268 with $\chi=-1$, 294 with $\chi=+1$, 17 with $p\mid\varepsilon$, the last all of period exactly $p$. The statement holds over any field: the points of the member at infinity are the directions with $1+\varepsilon m^2=0$, there are $1+\chi(-\varepsilon)$ of them, and the group is the conic minus these points. Over $\mathbb R$ that is $0,1,2$ for ellipse, parabola, hyperbola; over $\mathbb F_p$ the group $\mathbb A_\varepsilon^\times/\mathbb F_p^\times$ has order $p-\chi(-\varepsilon)$ (standard: the group of a conic over a finite field).
- **H11 ✅, now PROVEN.** Eisenstein at $p$, constant term $\pm p$, degree $(p-1)/2$ for all ten primes $3\le p\le31$; $U_k(2,1+\tau_7)\equiv k$ for $k\le14$. Proof (in the TeX): $\tau=(1-\zeta)(1-\bar\zeta)/((1+\zeta)(1+\bar\zeta))$ with $\zeta=e^{2\pi i/p}$; $1+\zeta=(1-\zeta^2)/(1-\zeta)$ is a unit and $(1-\zeta)$ is the prime above $p$, so $(\tau)=\mathfrak p$ in $\mathbb Q(\cos2\pi/p)$, and Galois-stability of $\mathfrak p$ makes the minimal polynomial Eisenstein. Also $2\cos(\pi/p)+2=(1+\zeta_{2p})(1+\bar\zeta_{2p})$ generates $\mathfrak p$ (Eisenstein for $p\le31$ as well), so $\sec(\pi/p)\equiv-1$ and the half-period sign $(1+g\,i)^p=-\sec^p(\pi/p)$ reduces to the unipotent $1$. **Answer to the April question:** the transfer is reduction modulo $\mathfrak p$; the elliptic mechanism $M^p=-I$ and the parabolic mechanism $(1+g\delta)^p=1$ are one identity read in two characteristics. Classical content (total ramification of $p$ in $\mathbb Q(\zeta_p)$, uniformiser $1-\zeta$); new only as a reading of the pencil, where the uniformiser is the coordinate of the period-$p$ member.
- **H12 ✅.** All seven $D$, including $D=61$ with $(x_1,y_1)=(1766319049,\,226153980)$; $N=1/x_1^2$ throughout. For $\varepsilon=-2$, $g=1$ the pairs $(p_k,q_k)$ are the Pell numbers A001333/A000129 with Cassini invariant $(-1)^{k-1}$.
- **H13 ✅, PROVEN.** The scan finds exactly $\{1,\tfrac13,3\}$ with first returns $4,6,3$; the Niven argument is the proof.

**Assessment.** H11 is the one place where the pencil was a lever rather than a lens: it turned "can the degeneration $c\to1$ transfer information?" into "which prime makes $\varepsilon$ vanish?", and that has a one-line answer. H10, H12 and H13 are consolidation: one formula where April had three, and the project's Pell and Pythagorean steps located on the hyperbolic and elliptic arcs. Not reinterpreted: the Wagstaff period halving, which concerns the affine sequence $(p_k,q_k)$ and the scale.

## Follow-up: the $p$-gon reduces to the naturals (H14)

Discussion (Jan: is the complex/dual/split-complex unification load-bearing or cosmetic?). Over $\mathbb R$ it is cosmetic: $\mathbb A_\varepsilon$ has three isomorphism classes and $\varepsilon$ is a scale. Over an arithmetic base it is load-bearing, and H11 is the parameter-level shadow of a point-level statement: the $p$-torsion of the period-$p$ member should reduce, point by point, to the counting orbit on the parabola. That would be the torus version of the degeneration of Kummer theory ($\mu_p$) to Artin–Schreier theory ($\mathbb Z/p$) over the prime above $p$.

### H14 — 🤔 (stated before the recorded run)

On the member $\varepsilon g^2=\tau_p=\tan^2(\pi/p)$ the orbit of the step is $m_k=\tan(k\pi/p)/\sqrt{\varepsilon}=g\,\tan(k\pi/p)/\tan(\pi/p)$, $k=0,\dots,p-1$; these are the $p$ points with $(1+m\,i)^p$ real, the $p$-torsion of the member, and for $\varepsilon=1$, $g=\tan(\pi/p)$ the vertices of the regular $p$-gon. **Prediction:** $r_k=\tan(k\pi/p)/\tan(\pi/p)$ lies in $K=\mathbb Q(\cos2\pi/p)$ and $r_k\equiv k\pmod{\mathfrak p}$ for every $k$, so $m_k\equiv k\,g$: modulo $\mathfrak p$ the $p$-gon is the counting orbit. **Reason:** $r_k=N_k(\tau)/D_k(\tau)$ with $N_k(x)=\sum_{j\ \mathrm{odd}}\binom kj(-1)^{(j-1)/2}x^{(j-1)/2}$ and $D_k(x)=\sum_{j\ \mathrm{even}}\binom kj(-1)^{j/2}x^{j/2}$ (imaginary and real part of $(1+it)^k$), and $N_k(0)=k$, $D_k(0)=1$, $\tau\in\mathfrak p$. **Checks:** (a) $N_k(x)-k\,D_k(x)$ is divisible by $x$ as a polynomial, $k\le p-1$, $p\le31$; (b) the field norm of $r_k-k$ over the $(p-1)/2$ real embeddings is an integer divisible by $p$, $p\le17$; (c) for $p=7$ the symbolic orbit of $g=1$ on $\varepsilon=\tau_7$ has $m_k-k$ of norm divisible by $7$. **Falsify:** any $k$ with $p\nmid$ norm, or a polynomial $N_k-kD_k$ not divisible by $x$. *(An exploratory scratch run of (b) preceded this commit; (a) and (c) are new.)*

### H14 result — ✅ PROVEN (script `scripts/pencil-mod-p.wl`, Corollary 7.3 in the TeX)

- (a) $N_k(x)-k\,D_k(x)$ divisible by $x$ for all $k<p$, all primes $p\le31$; and $N_k(\tau)/D_k(\tau)=\tan(k\pi/p)/\tan(\pi/p)$ symbolically for $p=7$.
- (b) Field norms of $r_k-k$ divisible by $p$ for $p=5,7,11,13,17$ (e.g. $p=5$: $r_2=2+\sqrt5$, $r_3=-2-\sqrt5$, $r_4=-1$, which are $2,3,4$ mod $\sqrt5$).
- (c) $p=7$, $g=1$, $\varepsilon=\tau_7$: the symbolic orbit equals $\tan(k\pi/7)/\tan(\pi/7)$, and $m_k-k$ has norms $0,-7,-56,203,56,7$.

Bonus identified while writing the proof: for $g=1$ the torsion is literally $\mu_p$. With $i^2=-\tau$, $K(i)=\mathbb Q(\zeta_p)$ and $(1+m_ki)/(1-m_ki)=\zeta_p^k$. So the picture is: the $p$-th roots of unity, which all collapse to $1$ modulo $\mathfrak p$, are kept apart by the slope coordinate, where they reduce to $0,1,\dots,p-1$. That is the torus analogue of $(\zeta^k-1)/(\zeta-1)\equiv k$.

**Assessment.** This is the answer to "load-bearing or cosmetic": over $\mathbb R$ the unification is cosmetic (three isomorphism classes, $\varepsilon$ a scale); over an arithmetic base the pencil is a torus degenerating to $\mathbb G_a$ with $\mu_p$ going to $\mathbb Z/p$, i.e. the deformation of Artin–Schreier to Kummer (Waterhouse, *A unified Kummer–Artin–Schreier sequence*, Math. Ann. 277, 1987; Sekiguchi–Oort–Suwa, *On the deformation of Artin–Schreier to Kummer*, Ann. Sci. ENS 22, 1989, pp. 345–375; both verified online). Known theory; the pencil's contribution is an elementary model in which the uniformiser is $\tan^2(\pi/p)$ and the degeneration is visible as "the $p$-gon becomes the naturals".

**Considered and rejected in the same discussion.**
- *Sign-cosine / class numbers via the pencil:* cosmetic. On the circle the orbit of $\tan(\pi/p)$ is the regular $p$-gon and Dirichlet's quarter-interval sum is the sum of $\chi$ over the first quadrant; relabeling, no mechanism. Structural reason: the pencil carries only the principal form $x^2+\varepsilon y^2$, class numbers count the non-principal classes (other conics of the same discriminant, torsors not through $P$). Speculative leftover: $\sigma(k)$ is the signature of the cyclotomic unit $2\cos(\pi/p)$ at the real places, so $W(p)$ is a character-weighted unit signature; untested against the unit-signature literature.
- *Wagstaff halving in the pencil's gauge:* the step has $(1+gi)^p=-(2/u)^p$ with $u=2\cos(\pi/p)$ a unit, and the twisted Wagstaff number $N_{K/\mathbb Q}(2^p+u^p)/p$ equals $p^{(p-1)/2}\,W_p\,R_p$ for $p\le19$ ($W_p\mid$ it because $2\equiv\omega^c$ kills a linear factor; $R_p$ has primes with $q^f\equiv1$ mod $2p$). Always composite, so the gauge does not help the Wagstaff prime question; the integer gauge of April is the right one.
