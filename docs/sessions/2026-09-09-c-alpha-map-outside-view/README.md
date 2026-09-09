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

Scripts: `scripts/01_outside_view.wl` (H1, H3, H4, H5, H7; output `01_output.txt`),
`02_euler_maximal.wl` (H2 and H7 reruns after two script bugs; `02_output.txt`),
`03_palindromic_54.wl` (5/4 and 7/3 by LLL at 2000 digits — insufficient, kept as a record;
`03_output.txt`), `04_conjugate_product.wl` (exact minimal polynomials via the product over
root subsets: 3/2, 4/3, 5/3, 5/4, 7/3, 6/5; `04_output.txt`).
Pre-registration commit: 9653319.

### H1 ✅ CONFIRMED — reflection identity and sup/inf duality

`C(α) − exp(−Σ_n P(S_n < n/α)/n)` and the strict counterpart vanish to the working precision
(25 digits) at 3/2, 2, 3, 5/3, √2, φ, π. So, for the column walk of i.i.d. Geometric(1/2):

    C(α)  = P(inf_n S_n/n ≥ 1/α),     C⁻(α) = P(inf_n S_n/n > 1/α),     2C(α) = P(sup_n S_n/n ≤ α).

The 1/2 cap of the value domain is P(inf_n S_n/n > 0) = P(G_1 ≥ 1) = 1/2, and
sup_n S_n/n =_d sup_n n/(1 + S_n). Monte Carlo (10⁵ walks, 200 columns, `01_output.txt`):
atoms of both suprema at 2, 3, 3/2, 4, 4/3, 5/3, 8/5, 5/2 agree with 2J within 1–2.5 standard
errors (e.g. 0.1458 / 0.1458 / 2J = 0.1459 at slope 2). Proof: swap n ↔ k in the sector sum
(w symmetric) and Σ 2^{−n}/n = log 2; in lattice-path language this is the R ↔ U reflection
with the forced first step, so it is elementary — but as a statement about the running mean
of an i.i.d. geometric sequence it is new and clean.

### H2 ✅ CONFIRMED — Euler product over the rationals

With λ(p/q) = log Φ_{p/q}(2^{−(p+q)}) summed over coprime p/q > α with q ≤ Q:

| α | Q | Λ(α) − Σ_{r>α} λ(r) | Sparre Andersen tail bound | [α,∞) version → Λ⁻ |
|---|---|---|---|---|
| 3 | 60 | 1.2e−17 | 5.5e−16 | 1.2e−17 |
| 5/2 | 100 | 2.4e−18 | 9.5e−17 | 2.4e−18 |
| 2 | 140 | 4.3e−13 | 1.8e−12 | 4.3e−13 |

So 2C(α) = Π_{r ∈ ℚ, r > α} Φ_r(2^{−(p_r+q_r)})^{−1}, 2C⁻(α) the same over r ≥ α; the integer
factors are Φ_k = 2/τ_k (checked to 15 digits, k = 2..6), so every multinacci constant above α
is a factor of 2C(α). The measure −dΛ = Σ_{n,k≥1} w(n,k) δ_{k/n} is invariant under α ↦ 1/α
and has atom log 2 at slope 1 (Σ binom(2m,m)/(2m 4^m) = log 2, `01_output.txt`), infinite
mass on every (1, 1+ε) (harmonic divergence, = C(1⁺) = 0), and finite mass above every α > 1.

### H3 ✅ CONFIRMED — jump ratio = geometric mean of the sub-unit master roots, a unit

|t_1 ⋯ t_q|^{1/q} = Φ_{p/q}(2^{−(p+q)})/2 = C/(2C⁻) to 40 digits at 2, 3, 3/2, 5/2, 4/3, 5/3,
7/3, 5/4, 7/4, 7/5, 8/5 (the product of the sub-unit roots is real also when they are complex).
Exact at 3/2: `MinimalPolynomial[Sqrt[Root[f,1] Root[f,2]]]` for f = t⁴+t³+t²−3t+1 is
x⁶ + x⁵ + 2x³ + x − 1, the paper's Bizley polynomial. Minimal polynomials of y with constant
term ±1 (unit) at 3 (deg 3), 3/2 (6), 5/2 (9), 4/3 (20), 5/3 (35); at 7/3, 5/4, 7/4, 7/5, 8/5 the
true degree exceeds the LLL cap 40 and the returned degree-40 polynomials are artefacts
(residual 10⁻²⁴⁵ instead of 10⁻²⁵⁹) — ignore them; unit-ness there rests on the proof:
every root of the reduced master polynomial M(t) = [t^{p+q} − (2t−1)^q]/(t−1) (monic,
M(0) = ±1) is a unit, and y^q = ±Π_{sub-unit} t_i by the Banderier–Flajolet product formula
E(z) = ((−1)^{q−1}/z) Π u_i(z) at z = 1/2 with t = u^q. This also explains the "no pattern"
verdict of the earlier LLL survey of σ/σ⁻ (STATUS, evening item 8): y^q is an elementary
symmetric function of a Galois-unstable subset of the master roots, so the degree of y is
the orbit size of that subset, not p + q − 1.

### H4 ✅ CONFIRMED — the palindromic open question has a negative answer, with a twist

Minimal polynomials of C(p/q) from the boundary system at 600 digits (all monic, irreducible,
residual ≤ 10⁻⁵⁸⁸; degree bound binom(p+q−1, q) respected):

| p/q | degree | palindromic | |N(C)| | p − q |
|---|---|---|---|---|
| 2 | 2 | yes | 1 | 1 |
| 3 | 3 | no (x³−4x²+6x−2) | 2 | 2 |
| 4 | 4 | no (x⁴−5x³+10x²−10x+3) | 3 | 3 |
| 3/2 | 6 | yes | 1 | 1 |
| 5/2 | 9 | no | 27 = 3³ | 3 |
| 7/2 | 28 | no | 78125 = 5⁷ | 5 |
| 4/3 | 20 | **yes** (new) | 1 | 1 |
| 5/3 | 35 | no | 32768 = 2¹⁵ | 2 |

The open question "does palindromicity hold for all rational slopes?" is answered: no, it
fails already at the integer slope 3. The twist: it holds at exactly the slopes with
p − q = 1 in the sample (2, 3/2, 4/3).

### H5 🔬 REFINED (post hoc) — norm of C(p/q) is a power of p − q

C(p/q) is an algebraic integer in all eight cases and |N(C(p/q))| = (p−q)^e with
e = 1, 1, 1, 1, 3, 7, 1, 15. The literal guess "= p − q" is ❌ FALSIFIED (5/2, 7/2, 5/3); the
weaker "power of p − q" survives. Mechanism known only for q = 1: N(σ(k)) = Π(1 − t_i^{k+1})
= Π(1 − t_i) · Π(1 + ⋯ + t_i^k) = M(1) · 2^k = (k−1) 2^k, and in general M(1) = p − q is the
product of (1 − t_i) over all master roots. The exponent e (1, 3, 7 at q = 2; 15 at 5/3) has no
formula yet; e = 2^m − 1 with m = 1, 2, 3, 4 is numerology at this sample size.
Refined conjecture (🤔, written after seeing the table): the minimal polynomial of C(p/q) is
palindromic ⟺ C(p/q) is a unit ⟺ p = q + 1. Left-to-right implications are trivial
(palindromic ⟹ constant term ±1) or follow from the norm pattern; the substantive claim is
"p = q + 1 ⟹ palindromic". Pre-registered test: 5/4 (degree bound 70) predicts palindromic
with constant term ±1; 7/3 (bound 84) predicts non-palindromic with |N| = 4^e.

**Test result (`04_conjugate_product.wl`, 20 s) — ✅ CONFIRMED on 5/4, 7/3 and 6/5.**
LLL at 2000 digits (`03_palindromic_54.wl`) could not resolve degree 70/84 (it returned the
pigeonhole artefacts of height 10^{2000/d}, non-monic, residual 10⁻¹⁹⁷⁰); the exact route is the
product Π_S (x − C_S) over all q-subsets S of the master roots, a symmetric function, hence in
ℤ[x] (coefficients integral to 10⁻⁴⁶⁰), factored over ℚ:

| p/q | degree (= binom(p+q−1,q)?) | palindromic | |N(C)| | p − q | d·q/(p+q−1) |
|---|---|---|---|---|---|
| 5/4 | 70 (yes) | **yes** | 1 | 1 | 35 |
| 7/3 | 84 (yes) | no | 2⁵⁶ = 4²⁸ | 4 | 28 |
| 6/5 | 252 (yes) | **yes** | 1 | 1 | 126 |

(3/2, 4/3, 5/3 re-derived exactly by the same route, identical to the 600-digit LLL polynomials.)
So "palindromic ⟺ p = q + 1" holds on all 11 slopes tested (2, 3/2, 4/3, 5/4, 6/5 yes; 3, 4, 5/2,
7/2, 5/3, 7/3 no), up to degree 252. Status: 🔬 NUMERICALLY VERIFIED (exact polynomials, 11/11),
no proof.

**Exponent formula (post hoc, exact in 11/11 cases):** e = d·q/(p+q−1) with d = deg C(p/q):
5/2: 9·2/6 = 3, 7/2: 28·2/8 = 7, 5/3: 35·3/7 = 15, 7/3: 84·3/9 = 28, integers: k·1/k = 1, and
trivially at p − q = 1. So |N(C(p/q))| = (p−q)^{dq/(p+q−1)}: every master root t_i lies in the
fraction q/(p+q−1) of the q-subsets and Π_{all i}(1 − t_i) = M(1) = p − q, which is what one gets
if C_S = (unit) · Π_{i∈S}(1 − t_i) on every orbit element — a guess for the mechanism, untested.

### H6 ✅ PROVEN — the inverse is a complete devil's staircase of box dimension zero

No computation. Q = (2C)^{−1} is continuous (2C strictly increasing), non-decreasing, and
constant on the plateau [2C⁻(r), 2C(r)] of length P(α* = r) = 2J(r) at every rational r > 1;
Σ 2J = 1 so the plateaus have full measure and Q is singular. By Besicovitch–Taylor (1954)
the upper box dimension of the residual set on [2C(a), 2C(b)], 1 < a < b, equals the
convergence exponent of the gap lengths, and Σ_{r ∈ (a,b]} J(r)^s ≤ Σ_q q(b−a) (Bq^{−3/2}μ(a)^q)^s
< ∞ for every s > 0: the exponent is 0. So C maps the irrationals of any compact slope
interval onto a set of box (hence Hausdorff) dimension 0 — the staircase has no fractal
structure away from the phase transition; the accumulation at α → 1⁺ (μ → 1) alone gives
exponent 1 there (N(ε) ~ ε^{−1}√log(1/ε) plateaus longer than ε). Contrast: the critical
circle-map staircase has residual dimension ≈ 0.87 (Jensen–Bak–Bohr); the Arnold-tongue
analogy (width ∝ K^q vs our μ(p/q)^q q^{−3/2}) is an analogy only, no mechanism claimed.

### H7 ✅ CONFIRMED — the maximal-ergodic inequality is uniformly weaker

2C is the law of the Hardy–Littlewood maximal function sup_n S_n/n, so 1 − 2C(α) ≤ 1/α.
Ratio ρ₀(α)^α / (1/α): 0.995 (1.1), 0.975 (1.25), 0.916 (1.5), 0.764 (2), 0.482 (3), 0.170 (5),
0.032 (8), decreasing; the two agree to first order at α → 1 (both 1 − ε) and differ at ε²/2.
Filed as "considered and rejected": the ergodic reading adds a name, not a bound.

## Answer to the question (summary)

Three coordinates on the value domain, each with its own structure:

1. **Λ = −log 2C ∈ (0, ∞)** (exponent coordinate): additive. Λ is the tail mass of the
   symmetric ray measure ν = Σ w(n,k) δ_{k/n}; jumps are ray sums λ(p/q); ν is invariant under
   α ↦ 1/α, which is the reflection identity H1 and the Euler product H2. This is the
   coordinate in which "C is a function of the Beatty sequence" becomes "C is a weighted
   lattice-point count in a sector".
2. **Q = (2C)^{−1} : (0,1) → (1,∞)** (quantile coordinate): continuous singular, complete
   devil's staircase, plateaus of length 2J(r) at every rational, residual dimension 0 (H6).
3. **ρ = 1 − 2C ∈ (0,1)**, −log ρ ≈ (⌊α⌋+1) log 2 (ruin coordinate; already in the paper):
   here the integer jumps are log τ_k and everything else is exponentially small.

The 1/(1−C) coordinate (multinacci τ_k at integers) does not extend: 1 − C(3/2) has norm −9.
The unit-valued object at rationals is the jump ratio y = C/(2C⁻) (H3), and C itself is a
unit exactly at p = q + 1 in the sample (H4/H5).

Outside lattice paths the map is: the distribution function of the maximal average
sup_n S_n/n of an i.i.d. Geometric(1/2) sequence (H1 gives its duality with the minimal
average); the idle probability of the D/Geo/1 queue with real inter-arrival α (relabeling of
the paper's risk-model reading — recorded, not pursued); an Euler product over ℚ of Bizley
values (H2); and a devil's staircase without fractal residual (H6).

### Considered and rejected

- Queueing (D/Geo/1 idle probability = 2C): same walk as the Sparre Andersen risk model
  already in the paper; adds vocabulary only.
- Mellin/Fourier transform of the law of α*: entire in s (exponential atom decay, 2^{−α} tail);
  no poles, nothing to read off. Fourier–Stieltjes transform is Bohr almost periodic (pure
  point measure) — true but generic.
- Maximal-ergodic inequality (H7): weaker than the smooth band everywhere.

## Proposed paper additions (Jan's call; not applied)

1. Remark after Theorem [Sparre Andersen formula]: the reflected series
   C(α) = exp(−Σ_n P(S_n < n/α)/n) = P(inf_n S_n/n ≥ 1/α); the factor 2 is P(G_1 ≥ 1);
   sup_n S_n/n =_d sup_n n/(1+S_n).
2. Corollary after Theorem [The jump ratio is Bizley's series]: σ/σ̃ = 2|t_1⋯t_q|^{1/q}
   (master equation = Banderier–Flajolet kernel equation in t = u^q), hence σ/(2σ̃) is an
   algebraic unit; and 2C(α) = Π_{r ∈ ℚ, r>α} Φ_r(2^{−(p_r+q_r)})^{−1}.
3. Open question 3 rewritten: palindromicity fails at 3, 4, 5/2, 7/2, 5/3 and holds at 2, 3/2, 4/3;
   |N(C(p/q))| is a power of p − q in all computed cases; conjecture "palindromic ⟺ p = q+1".
4. One sentence in Section 10: the inverse of 2C is a complete devil's staircase whose residual
   set has box dimension 0 on compact slope intervals (Besicovitch–Taylor).
