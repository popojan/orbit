# The map α ↦ C(α) seen from outside lattice-path counting

**Date:** 2026-09-09 (fresh follow-up after the merged paper and the BeattyBarrier module)
**Question (Jan):** reread `docs/papers/lattice-paths-beatty-barrier.tex`; does the map
α ↦ C(α) have properties interesting outside lattice-path counting? The value domain is
[0, 1/2); is there a transformation of C with different properties?

## Starting point

Everything in the paper reduces to one object: the column walk S_n = G_1 + ⋯ + G_n of
i.i.d. Geometric(1/2) variables (mean 1), with

    2C(α) = σ(α) = P(sup_n S_n/n ≤ α) = exp(−Σ_{n≥1} P(S_n > αn)/n)      (Sparre Andersen).

Write w(n,k) := binom(n+k, n) / ((n+k) 2^{n+k}) for the cycle-lemma weight of the lattice
point (n,k). Since binom(n+k−1, k)/n = binom(n+k, n)/(n+k), the exponent is a weighted
lattice-point sum over the open sector above the line of slope α:

    Λ(α) := −log 2C(α) = Σ_{n≥1} Σ_{k>αn} w(n,k),      w(n,k) = w(k,n).

The symmetry of w is the R ↔ U symmetry of the fair coin. All hypotheses below were
written before running `scripts/01_outside_view.wl`.

## Pre-registered hypotheses

- **H1 (reflection identity).** C(α) = exp(−Σ_{n≥1} P(S_n < n/α)/n) = P(inf_n S_n/n ≥ 1/α),
  and C⁻(α) = exp(−Σ_n P(S_n ≤ n/α)/n) = P(inf_n S_n/n > 1/α). Derivation: swap n ↔ k in
  the sector sum (symmetry of w) and use Σ_n 2^{−n}/n = log 2 for the k = 0 boundary.
  Consequence: the cap 1/2 of the value domain is P(inf_n S_n/n > 0) = P(G_1 ≥ 1) = 1/2,
  and sup_n S_n/n =_d 1/inf_n S_n/n conditioned on G_1 ≥ 1, i.e.
  sup_n S_n/n =_d sup_n n/(1+S_n). Falsifier: any mismatch beyond the truncation error
  (ratio μ(α)^{1/α}) at α ∈ {3/2, 2, 3, 5/3, √2, φ, π}. Status: 🤔 HYPOTHESIS.
- **H2 (Euler product over the rationals).** Regrouping the sector sum by rays,
  Λ(α) = Σ_{r ∈ ℚ, r > α} λ(r) with λ(p/q) = Σ_m binom(m(p+q), mp)/(m(p+q) 2^{m(p+q)})
  = log Φ_{p/q}(2^{−(p+q)}), hence 2C(α) = Π_{r ∈ ℚ ∩ (α,∞)} Φ_r(2^{−(p_r+q_r)})^{−1} and
  2C⁻(α) = the same product over [α, ∞). Falsifier: truncated product (q ≤ Q) not
  converging to 2C(3), 2C(5/2) within the Sparre Andersen tail bound. Status: 🤔 HYPOTHESIS.
- **H3 (jump ratio = geometric mean of the sub-unit master roots).** The master equation
  (2t−1)^q = t^{p+q} is the Banderier–Flajolet kernel equation u^{p+q} − 2u^q + 1 = 0 of
  the {+p, −q} walk in the variable t = u^q. With the BF product formula for the excursion
  generating function E(z) = ((−1)^{q−1}/z) Π u_i(z) at z = 1/2:
  y(p/q) := C(p/q)/(2C⁻(p/q)) = Φ_{p/q}(2^{−(p+q)})/2 = |t_1 ⋯ t_q|^{1/q}.
  Since the reduced master polynomial is monic with constant term ±1, every t_i is a unit,
  so y is an algebraic unit for every rational slope (generalizing ρ_k = 1/τ_k). Falsifier:
  |Π t_i|^{1/q} ≠ Φ(2^{−(p+q)})/2 at any of 3/2, 5/2, 4/3, 5/3, 7/3, 5/4, 7/4, 7/5, 8/5, or a
  minimal polynomial of y with constant term ≠ ±1. Status: 🤔 HYPOTHESIS (proof sketched).
- **H4 (palindromic open question, negative).** From (1−C)^{k+1} = 1 − 2C the minimal
  polynomial of C(3) is x³ − 4x² + 6x − 2 and of C(4) is x⁴ − 5x³ + 10x² − 10x + 3, neither
  palindromic; among integers only k = 2 is. Expect non-palindromic minimal polynomials
  at most tested non-integer slopes too. Status: 🤔 HYPOTHESIS (integers are exact).
- **H5 (norm of C(p/q)).** At integer slopes |N(C(k))| = k − 1, and |N(C(3/2))| = 1: both
  equal p − q. Guess: |N(C(p/q))| = p − q for all rationals (or at least a power of p − q).
  Falsifier: constant term of the minimal polynomial at 5/2, 4/3, 5/3, 7/2 not of that form.
  Status: 🤔 HYPOTHESIS (no mechanism known; low prior).
- **H6 (the inverse is a complete devil's staircase of box dimension zero).** Q := (2C)^{−1}
  on (0,1) is continuous, non-decreasing, constant on a plateau of length P(α* = r) = 2J(r)
  at every rational r > 1; plateaus have full measure. By Besicovitch–Taylor the upper box
  dimension of the residual Cantor set equals the convergence exponent of the gap lengths;
  since J(p/q) ≍ q^{−3/2} μ(p/q)^q with μ ≤ μ(a) < 1 on [a, b] ⊂ (1, ∞), that exponent is 0.
  No computation needed; the near-1 accumulation (μ → 1) gives exponent 1 there.
  Status: ✅ PROVEN (corollary of the paper's Theorem [Exact jump]).
- **H7 (maximal-ergodic inequality is weaker than the smooth band).** 2C is the law of the
  Hardy–Littlewood maximal function sup_n S_n/n, so 1 − 2C(α) ≤ E[G]/α = 1/α. Expect
  ρ_0(α)^α < 1/α for all α > 1 (near 1: ρ_0^α ≈ 1 − ε + ε²/2 vs 1/α ≈ 1 − ε + ε²).
  Status: 🤔 HYPOTHESIS.

## Results

(filled in after the run)
