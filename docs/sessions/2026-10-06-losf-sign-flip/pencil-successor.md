# Successor on a pencil of conics

**Date:** 6 October 2026
**Context:** README, sections H6–H9. The pencil
$$\mathcal C_s:\quad Y-aX^2+s\,(X^2+Y^2+2RY)=0$$
contains the parabola ($s=0$), the circle ($s=\infty$), and the line pair through the successor line $Y=0$ ($s=a$). Every member passes through $P=(0,0)$ with tangent $Y=0$.
Goal (Jan): develop this in the successor / rational-Circ language first, then map it to the classical reading.

## Construction (in Orbit's own terms)

1. **Rational coordinate.** Parametrise each member by the slope $m$ of the line through $P$ (projection from $P$). This works for the whole pencil at once, because $P$ is common to all members. $m=0$ is $P$ itself, the identity.
2. **Multiplication.** $A\otimes B$ is the point $C$ for which the chord $PC$ is parallel to the chord $AB$ (identity $P$). In Circ terms, $\otimes$ is a group law whose parameter stays rational.
3. **Successor.** Fix a step $g$ (a rational slope) and iterate $m_{k+1}=m_k\otimes g$ from $m_0=0$.

## Pre-registered predictions — 🤔 → all ✅ (S4 needed projective iteration, see results)

- **S1 (one law for the whole pencil).** $m_1\otimes m_2=\dfrac{m_1+m_2}{1-\varepsilon\,m_1m_2}$ with $\varepsilon=\dfrac{s}{s-a}$, independent of $R$. Expected values: parabola $\varepsilon=0$ (plain addition), circle $\varepsilon=1$ (tangent addition), hyperbolas $\varepsilon<0$, ellipses $\varepsilon>0$, line pair $\varepsilon=\infty$.
- **S2 (counting).** On the parabola $m_k=kg$, i.e. $X_k=kg/a$: the naturals.
- **S3 (successor recurrence).** Write $m_k=q_k/p_k$ with $p_k+q_k\,i_\varepsilon=(1+g\,i_\varepsilon)^k$, $i_\varepsilon^2=-\varepsilon$. Then $p,q$ satisfy $x_{k+1}=2x_k-(1+\varepsilon g^2)\,x_{k-1}$, and $q_k=g\,U_k(2,\,1+\varepsilon g^2)$ (Lucas sequence, discriminant $-4\varepsilon g^2$). Normalised Chebyshev parameter $c=1/\sqrt{1+\varepsilon g^2}$, so the regime is the sign of $\varepsilon$.
- **S4 (Circ).** On the circle ($\varepsilon=1$) the step $g=\tan(\pi/n)$ has period $n$; a rational $g$ gives a rational orbit that is not periodic (except $g=\pm1$, $n=4$). The Circ angle parameter and the rational coordinate are related by $m=\tan(\text{inscribed angle})$, and on the parabola they coincide.
- **S5 (similarity).** $\varepsilon$ is invariant under $X,Y\mapsto\lambda X,\lambda Y$ (with $a\to a/\lambda$, $R\to\lambda R$, $s\to s/\lambda$). Unlike `trip` (H7), the construction has no preferred unit.
- **S6 (link to H6 and H2).** Step by $g$ equals $\sigma_g\circ\sigma_0$, where $\sigma_d$ is the involution with centre at the ideal point of slope $d$. For the losf parabola ($a=2$, vertex $P$) the flip $u\to-u$ is $\sigma_3$, so H2's $\mathrm{losf}(-x)=\mathrm{losf}(x-\tfrac32)$ is one successor step with $g=3$.

## Results

Script: `scripts/pencil-successor.wl` (symbolic in $s,a,R,\varepsilon,g$ unless stated).

- **S1 ✅.** The chord-slope law equals $\dfrac{m_1+m_2}{1-\varepsilon m_1m_2}$ with $\varepsilon=\dfrac{s}{s-a}$ exactly, independent of $R$, and it is associative. $\varepsilon(0)=0$ (parabola), $\varepsilon(\infty)=1$ (circle), pole at $s=a$ (line pair).
- **S2 ✅.** Parabola orbit: $m_k=kg$, $X_k=kg/a$.
- **S3 ✅.** $m_k=q_k/p_k$ with $p_k+q_k i_\varepsilon=(1+g\,i_\varepsilon)^k$ (checked $k\le6$). $q_k=g\,U_k(2,1+\varepsilon g^2)$ (checked $k\le7$). Cassini $q_k^2-q_{k-1}q_{k+1}=g^2N^{k-1}$ with $N=1+\varepsilon g^2$. At $\varepsilon=0$, $g=1$: $q_k=0,1,2,\dots,8$.
- **S4 ✅.** Even $n$ makes the orbit pass the antipode of $P$, where $m=\infty$. The affine iteration then breaks, so the check uses $q_k$ (projective). For $g=\tan(\pi/n)$ the first return is exactly at $k=n$ ($n=3..12$). The rational step $g=\tfrac12$ gives a rational, non-returning orbit $0,\tfrac12,\tfrac43,\tfrac{11}2,-\tfrac{24}7,\dots$. Among rational $g=p/q$ with $p,q\le6$, only $g=1$ returns ($n=4$, within 40 steps). The slope from $P$ to the circle point at central angle $\theta$ is $-\tan(\theta/2)$.
- **S5 ✅.** $\varepsilon$ and the member equation are invariant under similarity.
- **S6 ✅ (sign corrected: the prediction said $g=3$; it is $g=-3$ in this order, $g=3$ for $\sigma_3\circ\sigma_0$).** $\sigma_d(m)=\dfrac{d-m}{1+\varepsilon dm}$ is an involution with $m\otimes\sigma_d(m)=d$, and $\sigma_g\circ\sigma_0$ is the step by $g$. For losf ($m=2X$), the flip $u\to-u$ is $\sigma_3$, and $\mathrm{losf}(-x)=\mathrm{losf}(x-\tfrac32)$ is $\sigma_0\circ\sigma_3$, one step with $g=-3$.

### Reading in Orbit's terms

- **One coordinate, one law, one parameter.** Every member of the pencil uses the same rational coordinate $m$ (the slope from $P$) and the same law $\otimes_\varepsilon$. Only $\varepsilon=s/(s-a)$ changes. The successor is $k\mapsto(1+g\,i_\varepsilon)^k$; its $q$-part is a Lucas/Chebyshev sequence with Cassini $g^2N^{k-1}$.
- **The regime is the member type**, not the step. $\varepsilon>0$ (ellipses, circle $\varepsilon=1$): oscillation. $\varepsilon=0$ (parabola): counting, $q_k=kg$, Cassini $g^2$ constant (the "corrected scaling" of 2026-04-04). $\varepsilon<0$ (hyperbolas): exponential. In April's language the step angle is $\tan\theta=g\sqrt\varepsilon$ (and $\tanh\theta=g\sqrt{-\varepsilon}$), with $c=\cos\theta=1/\sqrt{1+\varepsilon g^2}$.
- **Circ vs rational.** Circ keeps the angle parameter rational and makes $\otimes$ additive ($t_1+t_2+7/4$). Here the coordinate is rational and $\otimes$ is Möbius. The two agree only at $\varepsilon=0$, where the angle is $m$ itself. That is why the parabola is the only member on which uniform and rational coincide (README H8). On the circle you choose: algebraic periodic steps $g=\tan(\pi/n)$ (the `ρ[n]` analogue), or rational non-periodic steps.
- **Rational normalisation.** The normalised Chebyshev parameter $c=1/\sqrt N$ is rational iff $1+\varepsilon g^2$ is a square. For the circle that means Pythagorean steps ($g=(r^2-1)/2r$), for $\varepsilon=-1$ it means $g=2r/(1+r^2)$.
- **The successor line itself carries no group.** At $s=a$ the member is the line pair; the line $Y=0$ swallows $P$, every chord of the second line is horizontal, and $\otimes$ collapses ($\varepsilon=\infty$). Counting lives on the parabola; the line is its vertical shadow (Jan's `line[t]` and `para[t]` share $x$).

### Classical reading

| Orbit term | Classical name |
|---|---|
| $\otimes$ = parallel chord through $P$ | group law of a conic with identity $P$ and the line at infinity as "absolute" ($S^1$, $\mathbb G_a$, $\mathbb G_m$ for 0, 1, 2 points at infinity) |
| $1+g\,i_\varepsilon$, $i_\varepsilon^2=-\varepsilon$ | complex ($\varepsilon>0$), dual ($\varepsilon=0$) and split-complex ($\varepsilon<0$) numbers. Yaglom's three planar geometries, Cayley–Klein. |
| $\dfrac{m_1+m_2}{1-\varepsilon m_1m_2}$ | addition law of the generalised tangent ($\tan$, identity, $\tanh$) |
| successor $q_k$ | Lucas sequence $U_k(2,\,1+\varepsilon g^2)$, discriminant $-4\varepsilon g^2$. $U_k(2,1)=k$ is the degenerate (repeated-root) case. |
| $\varepsilon\to0$ inside the pencil | Inönü–Wigner contraction $SO(2)\to\mathbb R$ (named in 2026-04-04), realised here by moving along a pencil of conics |
| step $=\sigma_g\circ\sigma_0$ | product of two harmonic homologies with centres on the line at infinity. Its type is fixed by the pole of that line, the conic's centre (README H6). |
| pencil with common point and tangent | pencil of conics with a double base point. Its two parabolic members (parabola, parallel line pair) separate the elliptic and hyperbolic arcs. |

**Honest assessment.** Each row of the table is classical. The new part is the assembly: a single pencil, tangent to the successor line at $P$, on which one rational coordinate and one formula give rotation, counting and exponential growth, with the regime read off from the member. Compared with 2026-04-04, the parabolic case is now a genuine parabola carrying the counting group, not a degenerate point or line. The successor line is the shadow of that parabola and the degenerate member of the pencil. Not shown at this point: anything number-theoretic (periods mod $p$, Wagstaff) carried by this picture beyond what April already had. The section below, added later the same day, fills part of that gap.

## Reduction modulo a prime (README H10–H13; proofs in the TeX, section 7)

The construction is algebraic, so it reads over any field of characteristic $\ne2$.

- **The regime is the number of points at infinity.** A member has $1+\chi(-\varepsilon)$ points on the line at infinity, where $\chi(x)$ is $1,0,-1$ for a nonzero square, zero, a nonsquare; its group is the conic minus those points. Over $\mathbb R$: $0,1,2$ for ellipse, parabola, hyperbola. Over $\mathbb F_p$: the group $\mathbb A_\varepsilon^\times/\mathbb F_p^\times$ has order $p-\chi(-\varepsilon)$, so the projective period of the successor divides $p-\chi(-\varepsilon)$ and equals $p$ when $p\mid\varepsilon$. April's splitting rule, unipotent period and excluded primes in one line (579/579 random cases).
- **The period-$p$ members are the parabola modulo $p$** (✅ PROVEN). $\tau=\tan^2(\pi/p)=(1-\zeta)(1-\bar\zeta)/((1+\zeta)(1+\bar\zeta))$ generates the prime $\mathfrak p$ above $p$ in $\mathbb Q(\cos2\pi/p)$; its minimal polynomial is Eisenstein at $p$ (checked $p\le31$). So $U_k(2,1+\tau)\equiv k\pmod{\mathfrak p}$, and the half-period sign $(1+g\,i)^p=-\sec^p(\pi/p)$ reduces to $1$ because $\sec(\pi/p)\equiv-1$. This answers the open question of `../2026-04-04-algebraic-sine-successor/orbit-period-wagstaff.md`: the unipotent and the half-period mechanism are one identity in two characteristics.
- **The $p$-gon reduces to the naturals** (✅ PROVEN, README H14). On the member $\varepsilon g^2=\tau$ the orbit of the step is $m_k=g\tan(k\pi/p)/\tan(\pi/p)$, the $p$-torsion of the member; with $g=1$ one has $K(i)=\mathbb Q(\zeta_p)$ and $(1+m_ki)/(1-m_ki)=\zeta_p^k$, so the torsion is $\mu_p$ itself. Each $m_k\in K$ and $m_k\equiv k\,g\pmod{\mathfrak p}$: modulo $\mathfrak p$ the regular $p$-gon is the counting orbit $0,g,2g,\dots$ on the parabola. Point-level form of the previous item; the torus version of $\mu_p$ degenerating to $\mathbb Z/p$ (Waterhouse 1987; Sekiguchi–Oort–Suwa, *On the deformation of Artin–Schreier to Kummer*, Ann. Sci. ENS 22, 1989).
- **Pell on the hyperbolic arc.** On $\varepsilon=-D$ with $g=y_1/x_1$ the orbit is $m_k=y_k/x_k$ and $N=1/x_1^2$, $c=x_1$ (checked $D=2,3,5,6,7,13,61$). The slope coordinate carries the Pell convergents on the hyperbolas, the Pythagorean steps on the circle, the naturals on the parabola.
- **Rational periodic members** (✅ PROVEN, Niven): only $\varepsilon g^2\in\{1,3,\tfrac13\}$, periods $4,3,6$. The crystallographic restriction on the pencil.

Not reinterpreted: the Wagstaff period halving (affine sequence and scale).

