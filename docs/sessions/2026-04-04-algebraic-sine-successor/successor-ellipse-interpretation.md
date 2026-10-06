# Successor Orbit as Ellipse Projection

**Date:** 2026-04-08
**Status:** 🔬 NUMERICALLY VERIFIED

## The Result

The successor orbit `a_{k+1} = λ·a_k − a_{k-1}` with period T is the **imaginary-axis projection of a point moving on an ellipse** in the complex plane.

The ellipse is the sum of two counter-rotating phasors:

```
z(k) = e^{i(θ₀ - ωk)} + λ·e^{iωk}
       ╰─── radius 1 ───╯   ╰─ radius λ ─╯
           clockwise         counterclockwise
```

where ω = 2π/T is the angular frequency (1 radian/step for period 2π).

## Ellipse Geometry

Counter-rotating circles of radii R₁=1 and R₂=λ always produce an ellipse:

**Semi-axes: λ+1 and |λ−1|**

| λ | Semi-axes | Shape | Eccentricity |
|---|---|---|---|
| 0 | 1, 1 | **Circle** (trivial: alternation ±, steps of π) | 0 |
| 1 | 2, 0 | **Line segment** (degenerate) | 1 |
| 2 | 3, 1 | Ellipse 3:1 | √8/3 |
| 3 | 4, 2 | Ellipse 2:1 | √3/2 |
| φ | φ+1, φ−1 | Ellipse (φ+1):(φ−1) ≈ 4.24:1 | — |
| →∞ | λ+1, λ−1 | → **Circle** (ratio → 1:1) | → 0 |

**λ controls eccentricity, not frequency.** Frequency is controlled by the seed/period.

Both extremes (λ→0 and λ→∞) give circles, but for different reasons:
- λ=0: both phasors have equal radius (1 vs 0+1=1), but the orbit is trivially periodic (period 2)
- λ→∞: radii λ+1 ≈ λ−1, so the CCW phasor dominates and the ellipse rounds to a circle

## The λ=1 Degeneracy

At λ=1 the ellipse collapses to a line segment. The recurrence becomes `a_{k+1} = a_k − a_{k-1}`, which has period 6 for generic seeds. The trajectory oscillates along a 1D line in the complex plane — all rotational structure is lost.

This explains why λ=1 is special in the successor framework: it's the **transition between elliptic (λ>1) and degenerate (λ<1) regimes**.

## Transformation Matrix

For the explicit case `z(k) = e^{i(1-k)} + 2e^{ik}` (period 2π, λ=2):

```
[Re(z)]   [2+cos1  sin1 ] [cos k]
[Im(z)] = [sin1    2-cos1] [sin k]
```

Eigenvalues: **{3, 1}** (semi-axes)
Eigenvectors: **{Cot[1/2], 1}** and **{−Tan[1/2], 1}**
Tilt of major axis: **1/2 radian** (≈ 29°)

The successor orbit value `Sin[1−k] + 2Sin[k]` is the Im-projection, which equals `√(5−4cos1) · cos(k−φ)` where φ = ArcTan[sin1, 2−cos1].

## Unified Conic Picture: Three Regimes

The complex trajectory `z(k) = e^{i(θ₀ - ωk)} + λ·e^{iωk}` unifies all three successor orbit regimes. The frequency ω is determined by the seed: `o = 1/(λ² − 2λ·cos(ω) + 1)`.

| Seed o | ω | Conic | Orbit behavior |
|---|---|---|---|
| **o < 1** | real | **Ellipse** (semi-axes λ+1, λ−1) | Periodic oscillation |
| **o = 1** | 0 | **Point** (degenerate) | Fixed point |
| **o > 1** | imaginary (iθ) | **Hyperbola** | Divergence → Egyptian sqrt |

The transition at **o = 1** is the parabolic limit: T → ∞, ω → 0, ellipse shrinks to a point.

For o > 1: `ω = i·arccosh((λ²+1-1/o)/(2λ))`, so `cos(ω) = cosh(real) > 1`. The Chebyshev "rotation" becomes a "hyperbolic boost":

| | **Elliptic regime** (o < 1) | **Hyperbolic regime** (o > 1) |
|---|---|---|
| Trajectory | Ellipse | Hyperbola |
| Chebyshev | T_k(cos θ) = cos(kθ) — rotation | T_k(cosh θ) = cosh(kθ) — boost |
| Orbit | Oscillates (bounded) | Diverges (exponential) |
| Application | Successor orbits, periodicity | Egyptian sqrt, Pell solutions |

**Egyptian sqrt lives on the hyperbola.** The formula `GeneralizedEgyptSqrt[d, k, {p, q}]` = `(T_{k+1}(p)−1)/(q·U_k(p))` is the hyperbolic version of the same projection — with the ellipse replaced by a hyperbola, and oscillation replaced by exponential convergence to √d.

The Chebyshev polynomial seamlessly interpolates between rotation and convergence. The parameter λ controls the conic eccentricity in both regimes; the seed o controls which regime we're in.

## Spiral Regime: Complex λ

For complex λ, the eigenvalues ev₁·ev₂ = 1 still (Vieta), but |ev₁| ≠ |ev₂| ≠ 1. One eigenvalue grows, the other shrinks → **logarithmic spiral** (neither ellipse nor hyperbola).

| λ | Trajectory | Growth | Rotation |
|---|---|---|---|
| real, \|λ\|<2 | Ellipse | none (bounded) | ω rad/step |
| real, λ=2 | Line | linear (counting) | none |
| real, \|λ\|>2 | Hyperbola | exponential | none |
| **complex** | **Spiral** | exponential | nonzero |

### λ = i: Silver Ratio Spiral

The case λ = i gives a spiral with remarkable properties:

- **Growth rate: 1+√2 ≈ 2.414 (silver ratio / Pell constant)** per step
- **Rotation: exactly π/2 (90°) per step**
- Linear eigenvalues are iφ and -i/φ with |ev| = φ (golden ratio), but the Möbius orbit grows at the **silver ratio** — unexpectedly connecting two metallic means

The growth being the silver ratio 1+√2 (the Pell constant, fundamental solution of x²-2y²=−1) appearing from λ=i is unexpected and possibly deep. The current framework fully supports this — `SuccessorOrbit[o, k, I]` and `SuccessorFromPeriod[T, I]` work out of the box.

### The Full Classification

```
z(k) = e^{i(θ₀ - ωk)} + λ·e^{iωk}
```

| Regime | Seed o | ω | Conic | Im-projection |
|---|---|---|---|---|
| **Elliptic** | o < 1 | real | Ellipse (axes λ+1, λ−1) | cos(k+φ) |
| **Parabolic** | o = 1 | 0 | Line (degenerate) | A + Bk (counting) |
| **Hyperbolic** | o > 1 | imaginary | Hyperbola | cosh(kθ) → Egyptian sqrt |
| **Spiral** | — | complex (λ∈ℂ) | Logarithmic spiral | growing oscillation |

The first three regimes correspond to the triptych from the project:
- Elliptic ↔ CF(√d) — periodic, Lagrange
- Parabolic ↔ CF(e) — counting, Euler 1737
- Hyperbolic ↔ Egyptian sqrt — exponential convergence

The spiral regime is NEW and requires complex λ.

## Figures

- [figures/successor-ellipse-lambda2.pdf](figures/successor-ellipse-lambda2.pdf) — Ellipse trajectory with orbit points and component circles (λ=2, period 2π)
- [figures/orbit-vs-cosine.pdf](figures/orbit-vs-cosine.pdf) — Orbit value vs pure cosine overlay
- [figures/spiral-lambda-i.pdf](figures/spiral-lambda-i.pdf) — Spiral trajectory for λ=i (silver ratio growth, π/2 rotation)
