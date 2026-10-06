# The Parabolic Limit: Prime-Period Seeds Approaching the Naturals

**Date:** 2026-04-06
**Status:** ✅ PROVEN (asymptotics), 🤔 INTERPRETIVE (significance)
**Depends on:** [orbit-period-wagstaff.md](orbit-period-wagstaff.md)

## The Question

The naturals live at $o = 1$ (the parabolic boundary between oscillatory and
hyperbolic regimes). The prime-period seeds $o_p$ approach this boundary as
$p \to \infty$. What happens in this limit?

## Two Equivalent Parametrizations

The Chebyshev parameter $c$ and the seed $o$ are related (for $\lambda = 2$) by:

$$c = \frac{5o - 1}{4o}, \qquad o = \frac{1}{5 - 4c}$$

Both approach their boundary values simultaneously:

$$c_p = \cos(\pi/p) \to 1, \qquad o_p = \frac{1}{5 - 4\cos(\pi/p)} \to 1$$

## Asymptotics as $p \to \infty$

Expanding $c_p = \cos(\pi/p)$ in powers of $1/p$:

$$c_p = 1 - \frac{\pi^2}{2p^2} + \frac{\pi^4}{24p^4} - \cdots$$

The seed:

$$o_p = \frac{1}{1 + 2\pi^2/p^2 + \cdots} = 1 - \frac{2\pi^2}{p^2} + \frac{25\pi^4}{6p^4} - \cdots$$

The distance from the boundary:

$$1 - o_p \;\sim\; \frac{2\pi^2}{p^2}$$

The algebraic degree of $o_p$ over $\mathbb{Q}$:

$$\deg(o_p) = \frac{p-1}{2} \;\to\; \infty$$

The Wagstaff number (inverse norm):

$$W_p = \frac{2^p + 1}{3} \;\sim\; \frac{2^p}{3} \;\to\; \infty$$

## Integer vs Non-Integer: Where the Structure Lives

### Integer $p$ (locking points)

For integer $p$, the angle $\pi/p$ is a rational multiple of $\pi$, so
$e^{i\pi/p}$ is a root of unity (of order $2p$). This gives:

- **Exact periodicity**: the orbit closes after $2p$ steps
- **The identity $M^p = -I$**: holds exactly in $\mathrm{SL}_2(\mathbb{Z}[\cos(\pi/p)])$
- **Integer norm**: $\mathrm{Nm}(1/o_p) = \Phi_{2p}(\lambda) \in \mathbb{Z}$
- **Wagstaff/Mersenne classification**: orbit period mod $q$ detects divisibility

The integer points are **resonances** — the continuous rotation locks to a
rational angle, producing exact periodicity and integer-valued norms.

### Non-integer $t$ (generic points)

For non-integer $t > 0$, define $c(t) = \cos(\pi/t)$ and
$M(t) = \begin{pmatrix} 2c(t) & -1 \\ 1 & 0 \end{pmatrix}$.

The eigenvalues $e^{\pm i\pi/t}$ are **not** roots of unity (by Niven's theorem:
the only $\theta/\pi \in \mathbb{Q}$ with $\cos\theta \in \mathbb{Q}$ are
$\theta/\pi \in \{0, \pm 1/6, \pm 1/4, \pm 1/3, \pm 1/2, \pm 2/3, \pm 3/4, \pm 5/6, \pm 1\}$).

Therefore:

- **No exact period**: $M(t)^n \neq \pm I$ for any integer $n$
- **Dense orbit**: the orbit is equidistributed on the circle (Weyl)
- **No integer norm**: the "norm" is not well-defined as an integer
- **No Wagstaff classification**: nothing to halve, nothing to factor

The entire Wagstaff/Mersenne structure exists **only at the integer
locking points**. Between them, the orbit is quasiperiodic and
the algebraic structure dissolves.

## The Non-Uniform Limit

The limit $p \to \infty$ is **non-uniform** in a precise sense.

### The elliptic identity holds for each $p$...

$$M(p)^p = -I \qquad \text{(exact, for every integer } p \text{)}$$

### ...but the parabolic limit does not inherit it

The limiting matrix $M_\infty = \begin{pmatrix} 2 & -1 \\ 1 & 0 \end{pmatrix}$
is the transfer matrix of the naturals, with:

$$M_\infty^p = \begin{pmatrix} p+1 & -p \\ p & 1-p \end{pmatrix}$$

This is **not** $-I$ for any $p$. In fact, $\|M_\infty^p - (-I)\| = p + 2 \to \infty$.

### Perturbation amplification

The perturbation in the matrix is:

$$M(p) = M_\infty + \begin{pmatrix} 2(\cos(\pi/p) - 1) & 0 \\ 0 & 0 \end{pmatrix}
= M_\infty + O(1/p^2)$$

Yet the $p$-th power changes by $O(p)$. The **amplification factor**:

$$\text{amplification} = \frac{\|M_\infty^p - (-I)\|}{|c_p - 1|}
\;\sim\; \frac{p}{\pi^2/(2p^2)} = \frac{2p^3}{\pi^2}$$

| $p$ | Perturbation $|c_p - 1|$ | $\|M_\infty^p - (-I)\|$ | Amplification |
|-----|--------------------------|-------------------------|---------------|
| 3 | $5 \times 10^{-1}$ | 5 | 5 |
| 7 | $1.0 \times 10^{-1}$ | 9 | 45 |
| 23 | $9.3 \times 10^{-3}$ | 25 | 1342 |
| 101 | $4.8 \times 10^{-4}$ | 103 | 106467 |

The parabolic point is a **sensitivity singularity**: it amplifies
infinitesimal perturbations in the matrix into large changes in the orbit.
This is the standard behavior of matrix powers near a defective
(non-diagonalizable) point — the Jordan block $M_\infty$ has a repeated
eigenvalue 1, and splitting this eigenvalue into $e^{\pm i\pi/p}$ (a gap
of $O(1/p)$) changes the $p$-th power from $O(p)$ to $O(1)$.

## What Approaches What

As $p \to \infty$ through the primes, five quantities move simultaneously:

| Quantity | Value at $o_p$ | Limit as $p \to \infty$ | Rate |
|----------|----------------|-------------------------|------|
| Seed $o_p$ | $1/(5 - 4\cos\pi/p)$ | $1$ (naturals) | $1 - o_p \sim 2\pi^2/p^2$ |
| Chebyshev $c_p$ | $\cos(\pi/p)$ | $1$ (parabolic) | $1 - c_p \sim \pi^2/(2p^2)$ |
| Period | $2p$ | $\infty$ | linear |
| Algebraic degree | $(p-1)/2$ | $\infty$ | linear |
| Wagstaff number $W_p$ | $(2^p+1)/3$ | $\infty$ | exponential |
| Norm $\mathrm{Nm}(o_p)$ | $3/(2^p+1)$ | $0$ | exponential decay |

The approach to the boundary is **slow** ($\sim 1/p^2$ in the seed),
but the algebraic cost of periodicity grows **exponentially** ($\sim 2^p$).

## Interpretation

The parabolic boundary $o = 1$ is an **accumulation point** of the
prime-period seeds $\{o_p\}$, but a very special one:

1. **You can get arbitrarily close**: $|o_p - 1| < \epsilon$ for
   $p > \pi\sqrt{2/\epsilon}$.

2. **You can never arrive**: no periodic orbit has $o = 1$. The naturals
   are the $p \to \infty$ limit — "period infinity, degree infinity, cost infinity."

3. **The cost of proximity is exponential**: to get within $\epsilon$ of the
   boundary requires algebraic degree $\sim \pi/\sqrt{2\epsilon}$ and
   norm $\sim 3 \cdot 2^{-\pi/\sqrt{2\epsilon}}$. The norm vanishes
   **faster than any polynomial** in $\epsilon$.

4. **Two mechanisms, one period**: at the boundary, period $p$ (mod $p$) comes
   from nilpotence ($(M_\infty - I)^2 \equiv 0$). Near the boundary, period $p$
   (mod $q \mid W_p$) comes from Wagstaff divisibility ($-\lambda^p \equiv 1$).
   The mechanisms are algebraically unrelated but produce the same numerical
   period. The non-uniform limit is why they can coexist without contradicting
   each other.

## The Deformation: Elliptic → Parabolic

**Scripts:** [experiment-deformation.wl](experiment-deformation.wl),
[experiment-ellipse-degeneration.wl](experiment-ellipse-degeneration.wl)

### The continuous identity

The half-period negation $M(p)^p = -I$ at integer $p$ is the shadow of a
**continuous** identity. For the matrix power defined via eigendecomposition:

$$M(t)^t = -I \qquad \text{for ALL } t > 2, \text{ not just integers}$$

**Proof.** The eigenvalues of $M(t)$ are $e^{\pm i\pi/t}$. Raising to the $t$-th
power: $(e^{\pm i\pi/t})^t = e^{\pm i\pi} = -1$. Since both eigenvalues become
$-1$, we get $M(t)^t = -I$. $\square$

This works for $t = \pi$, $t = \sqrt{30}$, any real $t > 2$.
Verified numerically: see `experiment-deformation.wl`.

### The discontinuity at the boundary

The parabolic matrix $M_\infty = I + N$ (with $N^2 = 0$) has continuous power:

$$M_\infty^t = I + tN = \begin{pmatrix} 1+t & -t \\ t & 1-t \end{pmatrix}$$

This is **never** $-I$ for $t > 0$ (it would require $t = -2$).

So: $M(t)^t = -I$ for all finite $t$, but $M(\infty)^t \neq -I$ for any $t$.
The function $t \mapsto M(t)^t$ is **constant** ($= -I$) on the interior,
but the boundary value disagrees.

### The Lie algebra element

The generator $A(t) = t \log M(t)$ has an explicit form:

$$A(t) = \frac{-\pi}{\sin(\pi/t)} \begin{pmatrix} \cos(\pi/t) & -1 \\ 1 & -\cos(\pi/t) \end{pmatrix}$$

Its eigenvalues are $\pm i\pi$ — **fixed for all $t$**. But its entries diverge:

| $t$ | $\max|A(t)_{ij}|$ | Eigenvalues of $A(t)$ | $\mathrm{cond}(P)$ |
|-----|--------------------|-----------------------|--------------------|
| 3 | 3.6 | $\pm 3.14i$ | 2.3 |
| 10 | 10.2 | $\pm 3.14i$ | 6.5 |
| 100 | 100 | $\pm 3.14i$ | 63.7 |
| 1000 | 1000 | $\pm 3.14i$ | 636.6 |

The matrix grows but its eigenvalues don't — because the **eigenvectors collide**.
The gap between eigenvectors is $\sim \pi/t \to 0$, and the condition number
of the eigenvector matrix is $\sim t/\pi \to \infty$.

In the limit, $A(t)/t \to -N$ (nilpotent, eigenvalues 0), but
$A(t)$ always has eigenvalues $\pm i\pi$. The eigenvalues of the limit
$\neq$ limit of the eigenvalues — the hallmark of a defective matrix.

### Square-root sensitivity

The perturbation from the boundary is:

$$M(t) = M_\infty + \epsilon(t)\,E_{11}, \qquad \epsilon(t) = 2(\cos(\pi/t) - 1) \approx -\pi^2/t^2$$

The double eigenvalue 1 of $M_\infty$ splits into $e^{\pm i\pi/t}$,
with gap $2\sin(\pi/t) \approx 2\sqrt{|\epsilon|}$.

The splitting is proportional to $\sqrt{\epsilon}$, **not** $\epsilon$ — the
standard square-root sensitivity of a Jordan block perturbation. This is the
mechanism behind the $p^3$ amplification: perturbation $\epsilon \sim 1/p^2$
produces eigenvalue gap $\sim 1/p$, and the $p$-th power amplifies the gap
to $O(1)$.

### Geometric picture: the ellipse degeneration

![Ellipses degenerating into the naturals line](figures/ellipse-degeneration.png)

The orbit preserves the quadratic form $Q(x,y) = x^2 - 2c \cdot xy + y^2$.
In rotated coordinates $u = (x+y)/\sqrt{2}$, $v = (x-y)/\sqrt{2}$:

$$2\sin^2\!\left(\frac{\pi}{2p}\right) u^2 + 2\cos^2\!\left(\frac{\pi}{2p}\right) v^2 = C$$

The semi-axes:
- Along diagonal: $a_u = \sqrt{C/2} / \sin(\pi/2p) \to \infty$
- Perpendicular: $a_v = \sqrt{C/2} / \cos(\pi/2p) \to \sqrt{C/2}$
- Aspect ratio: $\cot(\pi/2p) \approx 2p/\pi$

As $p \to \infty$, the ellipse stretches infinitely along the diagonal $x = y$
while its width stays finite. In the limit: $(x-y)^2 = C$, a pair of parallel
lines. The naturals march along the line $x - y = 1$.

The "infinite circle" is literally a line.

### What the deformation tells us

The eigenvalue **spectrum** varies continuously: $e^{\pm i\pi/t}$ sweeps
smoothly from roots of unity toward 1. But the **algebraic structure** —
number field, Galois group, norm = Wagstaff number — exists only at the integer
locking points where $e^{i\pi/p}$ is a root of unity with finitely many conjugates.

Between the locking points, the orbit is quasiperiodic, the eigenvalue is
transcendental, and there are no conjugates to multiply. The Wagstaff number
is an intrinsically **discrete** phenomenon, visible only at the resonances
$t = 2, 3, 4, 5, \ldots$ of the continuous deformation.

The deformation provides a smooth interpolation of the dynamics, but NOT of
the arithmetic. The "bridge" between elliptic and parabolic exists for the
matrix and its orbits, but not for the number-theoretic content (norms,
divisibility, primality) that lives on top of it.

## Honest Assessment

The asymptotics ($1 - o_p \sim 2\pi^2/p^2$, amplification $\sim 2p^3/\pi^2$)
are elementary consequences of $\cos(\pi/p) = 1 - \pi^2/(2p^2) + \cdots$ and
the Jordan block structure of the parabolic limit. The non-uniform limit
($M(p)^p = -I$ but $M_\infty^p \neq -I$) is the standard sensitivity of
matrix powers near a defective eigenvalue. The continuous identity $M(t)^t = -I$
is immediate from eigenvalue computation. The square-root sensitivity is
textbook perturbation theory.

**What is interesting** is the juxtaposition: the naturals (containing the primes)
sit at exactly the point where the elliptic structure (encoding Wagstaff numbers)
degenerates. The "cost of periodicity" diverges exponentially as you approach the
very sequence that contains all the primes. The dynamics deform smoothly, but the
arithmetic doesn't follow — it exists only at discrete resonances.

Whether this separation between continuous dynamics and discrete arithmetic
can be exploited, or is merely a picturesque restatement of "roots of unity
are special," remains open.
