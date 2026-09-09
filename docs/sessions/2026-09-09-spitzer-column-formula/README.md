# Column representation and the Sparre Andersen formula for C(α)

**Date:** 2026-09-09 (third session of the day; chat-driven, scripts added afterwards)
**Paper:** `docs/papers/lattice-paths-beatty-barrier.tex`

## Starting question (Jan)

Now that C(α) has a geometric reading (tangent from (−1,0) to the upper convex hull of the
free walk), why was the count defined through paths (1,0) → (n,n) rather than through all
walks under the barrier? And is the maximal ratio α* a genuine object or a detour: does it keep
any contact with Sturmian words and irrationals, and can the relation α ↔ C(α) be sharpened?

## 1. Why (n,n) — recap of the original motivation

Traced to `docs/sessions/2026-04-11-polynomial-invariants/README.md`, Finding 10, commit 5fa5fde.
The framework then was `BeattyBallotCount[α, {m, j}]` with convergent endpoints (p_k, q_k).
The diagonal (n,n) was introduced as *one extraction* from that bivariate array, for four reasons:

1. **Catalan convention:** k = 1 gives A000108, so the family deforms Catalan.
2. **OEIS hit:** k = 2 gave A127927 with Kotěšovec's asymptotic 4ⁿ/(φ²√(πn)); this fixed the
   normalization C·4ⁿ/√(πn).
3. **"Diagonal" was a technique:** ore_algebra and Lipshitz–Rubel (diagonal of an algebraic
   bivariate GF is D-finite) were in use; the (n,n) diagonal is what holonomic guessing acts on.
4. One integer sequence per slope.

Meanders (all walks under the barrier) were never considered; the only mention is
"BW primarily studies excursions and meanders; our (n,n) diagonal is a different extraction"
(DIAGONAL-GENERALIZATIONS.md).

**What (n,n) actually fixes: the fair coin.** The uniform measure on paths to (n,n) agrees
with fair coin flips on prefixes (paper, Prefix-comparison lemma) and survival is decided in
the prefix (Late-ruin lemma). The rectangular diagonal (dx·n, n) failed on 2026-04-11 precisely
because it is a biased coin, P(U) = 1/(dx+1).

**All-walks normalization** (`scripts/01_allwalks_vs_diagonal.wl`, barrier y ≤ ⌊αx⌋):

| normalization | slope 2 (C = 0.3819660) | slope 3/2 (C = 0.2518482) |
|---|---|---|
| all N-step walks from (0,0) / 2ᴺ, N = 160 / 320 | 0.3819662 | 0.2518510 |
| all N-step walks from (1,0) / 2ᴺ | 0.7639324 → 2C | 0.5037018 → 2C |
| diagonal a(n)√(πn)/4ⁿ, n = 400 | 0.3825163 | 0.2525461 |

From the origin the first step is forced, so the limit is C(α) itself, with no factor ½ and no
√(πn), converging exponentially; the diagonal converges only at rate O(1/n) (the paper's
O(log²n/n)). For α = 1 the meanders are Binomial[N, ⌊N/2⌋] (verified N = 10, 11, 20, 21), so the
phase transition survives with exponents N^{−1/2} → N⁰ instead of n^{−3/2} → n^{−1/2}.

## 2. Convention unification in the paper (done)

The abstract and Section 7 use y ≤ ⌊αx⌋ with period q for α = p/q, but four places used the
reciprocal ⌊x/α⌋, ⌊qx/p⌋, "period p". With ⌊x/α⌋ and α > 1 no path reaches (n,n). Fixed:
line 381 (⌊αx⌋), lines 385–386 (⌊px/q⌋, period q), lines 701–702 (same), line 711
("transposed staircase" → "the same staircase, read as a function of the column τ").
PDF recompiled clean (30 pages).

## 3. Geometric reading, clarified

- The convex hull is that of **one** free (unconstrained) fair-coin walk, not of a family of
  walks. Each coin sequence gives one path, one hull, one tangent slope α*.
- (−1,0) is the original origin: the walk starts at (1,0), the barrier line y = αx passes
  through (0,0); in gap coordinates (τ, u) that origin sits at (−1,0) and u/(τ+1) = y/x.
- The tangent uses no barrier at all. The barrier enters afterwards as a threshold:
  survival ⟺ u_t ≤ ⌊α(τ_t+1)⌋ ⟺ u_t ≤ α(τ_t+1) ⟺ α* ≤ α. The floor disappears on lattice
  points; the comparison is **weak** (touching allowed), which is why σ = P(α* ≤ α) is a CDF and
  C is right-continuous. The strict barrier y < αx is α* < α, the paper's sharpened barrier, i.e.
  C⁻; the difference P(α* = α) = 2J(α) is the atom, nonzero exactly at rationals.

## 4. Column representation and the Sparre Andersen formula

**Column representation (exact).** In column x the fair coin makes G_x up-steps before the next
right-step; the G_x are i.i.d. Geometric, P(G = g) = 2^{−(g+1)}, mean 1. With
S_n = G_1 + … + G_n (negative binomial, P(S_n = k) = C(n+k−1, k)·2^{−(n+k)},
P(S_n ≤ m) = I_{1/2}(n, m+1)):

```
survival at slope α  ⟺  S_n ≤ ⌊α n⌋ for all n ≥ 1,        α* = sup_n S_n / n .
```

The Beatty sequence ⌊αn⌋ is literally the input C reads; the Sturmian word of α is its
difference sequence.

**Sparre Andersen / Spitzer identity** (Feller II, XII.7; i.i.d. steps G_n − α, drift 1 − α < 0):

```
2C(α)  = σ(α)  = exp( − Σ_{n≥1} (1/n) · P(S_n > ⌊αn⌋) )        (weak barrier)
2C⁻(α) = σ⁻(α) = exp( − Σ_{n≥1} (1/n) · P(S_n ≥ αn) )         (strict barrier)
σ/σ⁻ (p/q)     = exp( Σ_{m≥1} C(m(p+q), mp) / (m(p+q)) · 2^{−m(p+q)} )
```

Truncation error of the series is O(μ(α)^{n_max}), μ(α) = (α+1)^{α+1}/(2^{α+1}α^α).

**Status: ✅ PROVEN (classical identity; column representation trivial), 🔬 verified**
(`scripts/02_spitzer_formula.wl`, pre-registered H1–H4 all confirmed):

| α | Spitzer series | reference |
|---|---|---|
| 2 | 0.381966011250105 | 1/φ², 15 digits |
| 3 | 0.45631098730792363842914402819825 | root of x³−4x²+6x−2, 28 digits |
| 3/2 | 0.251848165836286 | paper's algebraic value 0.2518481658362864629 |
| 5/2 | 0.4123761174 | survey 0.4124 |
| φ | 0.268433656297250 | STATUS 47-digit DP: 0.268433656297… |
| √2 | 0.210868174592091 | STATUS 47-digit DP: 0.210868174592… |
| √3 | 0.2890061023 | new |
| π | 0.4563566879 | new |
| J(3/2) | 0.02729228399439 | paper: 0.0272922840 |

C at irrationals is now computable to any precision (geometric convergence), instead of
extrapolated along continued-fraction ladders.

**Regularity read off the series (sketch, not a written proof).** For β > α,
log σ(β) − log σ(α) = Σ (1/n) P(⌊αn⌋ < S_n ≤ ⌊βn⌋): only columns where the Beatty digits
differ contribute, with weight ≈ μ(α)ⁿ n^{−3/2}.
- Left jump at p/q: digit n = q flips at once ({pn/q} = 0): an atom.
- Right flatness at p/q: a flip needs nε ≥ 1/q, so the first contribution is μ^{1/(qε)}; this is
  the M = ⌊1/(qε)⌋ of the paper's proof.
- Irrationals: the first flip is the return time of {αn} into a window of width nε; badly
  approximable α give n ~ ε^{−1/2}, modulus exp(−c ε^{−1/2}) (the paper's stretched exponential).

## 5. Exact jumps

**σ/σ⁻ is a generalized binomial series.** With ln B_t(z) = Σ_{k≥1} C(tk, k)/(tk)·z^k,
B_t = 1 + z·B_t^t (Graham–Knuth–Patashnik 5.58–5.61), t = (p+q)/p, z = 2^{−(p+q)/p}, the jump
series is the part k ≡ 0 (mod p) of ln B_t(z), a root-of-unity filter; hence σ/σ⁻ is algebraic.
The convergence condition |z| < (t−1)^{t−1}/t^t is exactly μ(α) < 1, i.e. α > 1.

**Integer slopes (✅ PROVEN, 🔬 20 digits for k = 2..5,** `scripts/03_jump_ratio_algebraic.wl`):
no filter, B = B_{k+1}(2^{−(k+1)}), and B = 2u turns B = 1 + zB^{k+1} into the ruin equation
u^{k+1} − 2u + 1 = 0; the branch B(0) = 1 lands on u = ρ_k ∈ (½, 1):

```
σ/σ⁻(k) = 2ρ_k = 2/τ_k,   C⁻(k) = (1−ρ_k)/(2ρ_k) = (τ_k−1)/2,   J(k) = (1−ρ_k)(2ρ_k−1)/(2ρ_k),
J(2) = (7 − 3√5)/4 = 0.0729490168…
```

This reproduces the paper's Corollary [Integer slopes] (J(k) = (τ_k−1)/(2τ_k^{k+1}) via
2 − τ_k = τ_k^{−k}) by an independent route.

**Slope 3/2 (✅ PROVEN by exact cross-check,** `scripts/05_algebraic_crosscheck_32.wl`): the series
value 1.12153894064376… was identified by RootApproximant as a root of
x⁶ + 2x⁵ + 16x³ + 32x − 64; RootReduce of C(3/2)/(C(3/2) − J(3/2)) from the paper's exact
polynomials gives the **same** minimal polynomial. C⁻(3/2) has minimal polynomial
64x⁶ + 256x⁵ + 336x⁴ + 56x³ − 84x² + 16x − 1.

**Ballot term = m = 1.** The m = 1 term of the jump series is (p+q−1)!/(p!q!)·2^{−(p+q)} = b(p/q),
the ballot number of the paper's Theorem [Ballot form of the jump]; the cycle-lemma factor 1/q
is the 1/(mq) of the series. Higher m are multiples of the period, bounded by the entropy bound
P(S_{mq} = mp) ≤ μ^{mq}.

## 6. κ(α) = C(α) — closes an open item

From σ = σ⁻e^Λ: **J(p/q) = C⁻(p/q)·(e^Λ − 1)** exactly, and with Λ = b(1 + O(√q μ^q)):

```
J(p/q) = C⁻(p/q) · b(p/q) · (1 + O(√q μ(p/q)^q)) .
```

The paper writes J = κ(p/q)·b·(1+ε) with ε = O(q^{3/2}μ^q), so κ(p/q) = C⁻(p/q)(1 + O(q^{3/2}μ^q)),
and along convergents of an irrational α (C continuous there, C⁻(p_k/q_k) → C(α)):

**κ(α) = C(α).** STATUS listed κ(φ) ≈ 0.267, κ(√2) ≈ 0.211 as "closed form unknown";
C(φ) = 0.26843, C(√2) = 0.21087.

🔬 `scripts/04_kappa_equals_C.wl` (pre-registered H9): J/b at convergents of φ decreases
0.584, 0.437, 0.430, 0.383, 0.347, 0.315, 0.291, 0.277 (q = 1..34), ratio to C(φ) 1.0304 at 55/34;
at 99/70 for √2 ratio 1.0304. Both match the predicted first correction 1 + μ^q/2^{3/2}
(μ(φ)^{34}/2.83 = 0.029, μ(√2)^{70}/2.83 = 0.030). C⁻(p_k/q_k) itself oscillates within 10⁻⁴ of
C(α) from q = 13 on.

Status: ✅ PROVEN modulo the paper's ε-bound and continuity theorem plus the elementary
estimate Λ = b(1+O(√q μ^q)) (entropy bound); the estimate is not yet written out in the paper.

## 7. Erratum found in the paper

Remark [Palindromic symmetry] after eq. (C32-poly) and the corresponding open question in
Section 11 claim that palindromic coefficients mean "if C is a root then so is 1 − C". A
self-reciprocal polynomial pairs roots x ↔ 1/x. Checked exactly (script 05): 1 − C(3/2) is **not**
a root, 1/C(3/2) = 3.97064… **is** (roots: 0.25185, 3.97065, two complex pairs). The
probabilistic interpretation "below ↔ cross" offered there has no basis. Not yet corrected.

## 8. Literature check (2026-09-09, evening)

- **σ series = Sparre Andersen / Spitzer.** Feller II, XII.7; Spitzer 1956 ("A combinatorial
  lemma…"). The physics literature calls the same identity the generalized Sparre Andersen
  theorem for lattice walks, Q(s) = exp[Σ sᵐ/m · P(x_m ≤ 0)] (Mounaix–Majumdar–Schehr,
  arXiv:2005.02293; Godrèche–Luck, arXiv:2204.07392, who note rational-vs-irrational parameter
  effects on lattices). Banderier–Wallner (2019, line 411 of the local text) mention "the Spitzer
  formula, the Sparre Andersen formula" as avatars of the cycle lemma. No source combines it
  with a Beatty threshold / irrational slope: the identity is classical, the application is not
  in print as far as found.
- **Jump ratio = Bizley's formula (1954).** `scripts/07_bizley_identity.wl`: the series
  exp(Σ_j C(j(p+q), jp)/(j(p+q)) t^j) is exactly Bizley's generating function Σ Φ_k t^k for the
  number Φ_k of monotone paths (0,0) → (kq, kp) weakly below y = (p/q)x (Bizley, J. Inst.
  Actuaries 80, 1954, local copy `papers/bizley-1954-lattice-paths.txt`; restated as Theorem 2.1
  "Bizley's formula, Grossman's formula" in Banderier–Wallner 2019). Formal identity checked to
  t⁸ for 3/2; Bizley's own example m = 3, n = 2 has F₁ = 2, F₂ = 21, F₃ = 1001/3, our terms for
  slope 3/2; Φ_k(3/2) = 1, 2, 23, 377, 7229, … So **σ/σ⁻(p/q) = Φ(2^{−(p+q)})**, and
  probabilistically σ/σ⁻ = 1/(1 − θ) with θ = P(the weakly surviving walk returns to a lattice
  point of the line), i.e. the expected number of line contacts (counting the start) of a
  surviving walk. Bizley's ψ_k (no contacts) gives θ = Σ ψ_k 2^{−k(p+q)} = 1 − e^{−Λ}. The
  paper's ballot term is Φ₁·2^{−(p+q)} with Φ₁ = C(p+q, p)/(p+q), the rational Catalan number.
  Algebraicity of the ratio follows from Banderier–Wallner's algebraicity of Bizley's GF.
- **Discrete-time risk theory.** The gap walk αn − S_n is the discrete-time risk process with
  premium rate α per period and i.i.d. Geometric(1/2) claims (a Sparre Andersen risk model):
  Gerber 1988 (compound binomial), Shiu 1989 (eventual ruin), Dickson 1994 (geometric claims),
  review Li–Lu–Garrido 2009 (RACSAM). All assume integer premium (usually 1); Grigutis–Šiaulys
  et al. extend to integer premium rates with Spitzer-type arguments (e.g. arXiv:2104.14771).
  A *real* premium rate is exactly what produces the Beatty staircase on the lattice; not found
  in print. Good framing sentence for the paper.
- **Banderier–Wallner "Lattice paths below a line of irrational slope"**: announced as "in
  preparation" (2016 in the chapter, 2017 in Wallner's dissertation); neither Wallner's nor
  Banderier's homepage lists it (checked 2026-09-09). No published competitor for the
  irrational case. Their chapter touches irrational slopes only in Lemma 7.4 (at most one
  boundary starting point).
- Possibly citable for the geometric reading: convex hulls / concave majorants of random walks
  (Abramson–Pitman–Ross–Uribe Bravo 2011; arXiv:1704.01377). Not needed for any proof.

## 9. Minimal polynomials of the jump ratio — low added value

`scripts/06_ratio_minpolys.wl` (220-digit series, RootApproximant with degree cap 24, residual
checked at full precision). Genuine identifications (residual ≤ 10^{−214}):

| p/q | degree of σ/σ⁻ | polynomial in y = σ/(2σ⁻) |
|---|---|---|
| k = 2, 3, 4 | k | y^k + … + y − 1 (multinacci, y = ρ_k) |
| 3/2 | 6 | y⁶ + y⁵ + 2y³ + y − 1 |
| 5/2 | 9 | y⁹ + y⁷ − 2y⁶ + 2y⁵ + 2y⁴ + 4y³ + y² − 1 |
| 4/3 | 20 | coefficients in {0, ±1, ±3, ±4, ±8} |

For 7/2, 5/3, 7/3, 8/3 the returned degree-24 polynomials have residual ≈ 10^{−144} (the
identification precision), i.e. artifacts: the true degree exceeds 24. Degrees k, 6, 9, 20 show
no pattern I can state; an apparent root symmetry y ↔ −1/y (true for φ) fails already at k = 4.
Verdict: beyond one worked example (3/2, cross-checked exactly in script 05) the polynomials are
numbers, not structure. If exact polynomials are wanted for more slopes, the right route is
RootReduce on the paper's exact C and C⁻ (boundary systems), not LLL.

## 11. Paclet module `Orbit/Kernel/BeattyBarrier.wl` (test-first, 497/497)

`BeattyBarrierConstant[α]` (Sparre Andersen series; `"Barrier" -> "Strict"` gives C⁻;
`Method -> "DynamicProgramming"` is an independent column DP), `BeattyBarrierJump[p/q]`,
`BizleyCount[p/q, k]`, `BizleyGeneratingFunction[p/q, t]`. `BeattyBallotCount` and
`BeattyBallotQ` moved here verbatim from PellEquation.wl.

**Exact finite-horizon survival** (Jan's question "why does the DP return a float?"): the DP's
natural exact output is σ_n = P(no ruin through column n), a dyadic rational that only
converges to 2C(α); returning it under the constant's name would misrepresent a truncation.
So `BeattyBarrierSurvival[α, n]` and `[α, All, n]` expose σ_n exactly (integer path-count DP
c_n(s) = c_n(s−1) + c_{n−1}(s), σ_n = Σ c_n(s)2^{−(n+s)}), and the DP method of the constant
rounds it. Bonus: the paper's Lemma [First ruin in a column] is now an exact test,
σ_{x−1} − σ_x = BeattyBallotCount[1/α, x]·2^{−(x+⌊αx⌋)}, including the ballot number at x = q.

**Symbolic truncation** (`BeattyBarrierSeries[α, k]`, Jan's request): the k-term truncation as an
explicit expression, ½exp(−Σ_{n≤k}(1 − I_{1/2}(n, ⌊nα⌋+1))/n), exact for rational α, symbolic in
α otherwise (the slope enters only through Floor[n α]); symbolic k gives an `Inactive[Sum]` over
\[FormalN]; `"Form" -> "Exponent"` returns the partial sum of −log 2C; `"ErrorBound" -> True`
returns {approximation, bound} with 0 ≤ approximation − C(α) ≤ (e^B − 1)/2,
B = μ^{k+1}/((k+1)(1−μ)), as a closed expression in α. Nine tests.

**Convention decision:** the ballot functions keep the staircase ⌊x/α⌋ (paper
`beatty-ballot.tex`, hits at convergent numerators; 67 session scripts use it); the barrier
functions take the barrier paper's slope α > 1 with y ≤ ⌊αx⌋. Flipping the ballot convention
would be a one-line change (S = Floor[alpha x]) but a pure relabeling α ↔ 1/α, no semantic
content; the only genuine semantic fact is that the *diagonal* endpoint (n,n) is unreachable for
slope ≤ 1, which is a property of the target, not of the parameter. Bridge documented in the
module header: a_α(n) = BeattyBallotCount[1/α, {n, n}].

## 12. Dropping the floor gives the smooth envelope (Jan's question, `scripts/11_floorfree_envelope.wl`)

**Question:** is the floor in the series needed for both barrier options?
**Pre-registered expectation:** dropping it gives some smooth interpolant through the integer
values, not necessarily anything known.
**Result (🔬 24 digits at 3/2, 5/2, 8/5, φ, 2; limited by FindRoot precision):**

```
½ exp(−Σ_n (1 − I_{1/2}(n, αn + 1))/n) = U(α) = 1 − ρ₀(α)          (weak, floor removed)
½ exp(−Σ_n (1 − I_{1/2}(n, αn))/n)     = L(α) = (1 − ρ₀(α)^α)/2    (strict, floor removed)
```

with ρ₀^{α+1} = 2ρ₀ − 1 the paper's smooth root. The floor is therefore not a technicality:
it is exactly what separates C from its smooth envelope. The two series coincide when αn ∈ ℤ
for all n, i.e. at integer slopes, where U = C and L = C⁻ (the paper's equality cases).

**Proof sketch (✅ modulo writing it out):**
- Poisson embedding: 1 − I_{1/2}(n, b) = P(Γ_n > Γ_b) for independent Gamma(n), Gamma(b)
  (Beta–Gamma). For b = ⌊αn⌋ + 1 this is P(S_n > ⌊αn⌋) (event order of two rate-1 Poisson
  processes = fair coin); for real b = αn it is P(W_n > 0) for the continuous walk
  W_n = Σ_{i≤n}(E_i − A_i), E_i ~ Exp(1), A_i ~ Gamma(α), mean 1 − α < 0.
- Strict: Sparre Andersen for W gives P(sup_{n≥1} W_n ≤ 0) = exp(−Σ P(W_n > 0)/n). Upward
  jumps of W are Exp(1), so ascending ladder heights are Exp(1) and P(sup W > x) = (1−θ*)e^{−θ*x}
  with θ* the Lundberg root of (1−θ)(1+θ)^α = 1. Substituting ρ₀ = 1/(1+θ*) turns this into
  ρ₀^{α+1} = 2ρ₀ − 1, and P(sup W ≤ 0) = θ* = 1 − ρ₀^α = 2L(α).
- Weak: 1 − I_{1/2}(n, αn+1) = P(Γ_n > Γ_{αn} + E_0) = P(W_n > E_0) = E[(1 − e^{−W_n})⁺], and
  Spitzer's formula for the supremum, E[e^{−M}] = exp(−Σ E[(1 − e^{−W_n})⁺]/n), gives
  E[e^{−M}] = P(M ≤ E_0) = 1 − (1−θ*)/(1+θ*) = 2θ*/(1+θ*) = 2(1 − ρ₀) = 2U(α).
- Consequence: the smooth band L ≤ C⁻ ≤ C ≤ U (paper, Theorem [Smooth upper bound] and
  Corollary [smooth band], proved there by a martingale) follows termwise, since I_{1/2}(n, ·)
  is increasing and ⌊αn⌋ + 1 ≤ αn + 1, ⌈αn⌉ ≥ αn.

**Paclet:** `BeattyBarrierSeries[α, k, "Floor" -> False]` gives the floor-free truncation (same
error bound, since the Chernoff rate of W is the same μ(α): inf_θ 1/((1−θ)(1+θ)^α) = μ(α)).
Two tests (convergence to U and L at 3/2; coincidence at slope 2).

**Not done:** writing the proof into the paper as a Proposition ("the smooth envelope is the
floor-free series") with the termwise re-proof of the band. Jan's call.

## Adversarial notes

- The Sparre Andersen identity is textbook; the contribution is the column representation
  making it applicable and the consequences (explicit C at irrationals, exact jumps, κ = C).
  The jump ratio is Bizley's 1954 generating function evaluated at 2^{−(p+q)} (Section 8), so
  the "exact jump" is a classical object in a new role, not a new function.
- σ(p/q) itself does not become a closed form: the double sum over k > pn/q is a Beatty cut of
  a rational bivariate GF (Banderier–Wallner territory); the master equation + boundary system
  remains the efficient algebraic route.
- Regularity re-derivations in §4 are sketches; the paper's coupling proofs stand.

## Paper revision — DONE (three commits, 2026-09-09 evening)

Executed as a targeted restructure of the second half in three stages, each compiled and
committed separately (stage A `46eedf6`, stage B `bdff875`, stage C see git log):

- **A (additive):** new §7.2 "The column representation and the Sparre Andersen formula" —
  Lemma column representation, Theorem Sparre Andersen (σ and σ̃ series, tail bound), Corollary
  values at irrational slopes (30-digit table for √2, φ, √3, I₀(2)/I₁(2), e, π; `scripts/08`
  confirms the paper's 45-digit DP values of C(φ), C(√2) to all digits), Theorem jump ratio =
  Bizley's series (algebraic; 2ρ_k at integers), contacts remark, slope-3/2 example; abstract
  and introduction updated; six bib entries added (all verified).
- **B:** §8 proofs of Left limit / Right flatness / Continuity at irrationals replaced by termwise
  series comparison with explicit bounds μ^N/(N(1−μ)), N = ⌈1/(qε)⌉ (rate μ(p/q) on both sides);
  §9 Contact-rate theorem, Jump-decay corollary and Ballot-form theorem collapsed into Theorem
  [Exact jump] J = C⁻(Φ(2^{−(p+q)})−1) = C⁻·b·(1+O(√q μ^q)); cycle lemma and tilt identity kept
  as remarks; the paper's own J/b numbers (0.2686 at 144/89, 0.2110 at 239/169) now read as
  κ(α) = C(α).
- **C:** §6 palindromic remark corrected (1/C, not 1−C); §10 kinks bullets, hierarchy table and
  §11 summary/open questions updated (κ(α) item closed, Bizley bullet added).

Not done, deliberately: deterministic E[α*] (rational sum converges only like Q^{−1/2}, MC kept);
CF-ladder examples in §10.2 kept (they illustrate the pure-jump mechanism, not just numerics).

The original plan, for the record:

1. New subsection after Prop. [The maximal ratio]: column representation, Sparre Andersen series
   for σ and σ⁻, jump-ratio series, algebraicity via B_t, integer case 2ρ_k. Headline formula
   into abstract and introduction.
2. §8 (Left limit, Right flatness, Continuity at irrationals): replace the coupling proofs by
   termwise comparison of the series (each ≤ 10 lines). Lemma [Column comparison] and
   Lemma [Late-contact bound] then lose their §8 uses (they remain used at lines 1165, 1292,
   1553 — check before removal). Pure-jump theorem unchanged.
3. §9 (Contact rate, Jump decay, First ruin in a column, Ballot form): collapse into one exact
   theorem J = C⁻(e^Λ − 1) with corollary J = C⁻·b·(1+O(√q μ^q)); κ replaced by C⁻, error
   improved from q^{3/2}μ^q; keep the cycle-lemma remark and the tilt identity as remarks.
4. §10: shrink the CF-ladder extrapolation subsections to a verification paragraph plus a table
   of C at irrationals from the series; replace the Monte Carlo mean of α* by a deterministic
   value; keep the smooth envelope and sandwich bounds (independent).
5. Open questions: remove κ(α); fix the palindromic remark.

Suggested staging: (1) additive first, compile, check; then (2)–(3) once the new proofs are
written; then (4). Old text stays in git history.

## Open directions (gated)

- **Write the paper revision** as above (editorial, concrete).
- **Literature check:** discrete-time ruin with a Beatty/periodic threshold; Sparre Andersen
  with lattice drift. Cheap; decides how the new subsection is framed.
- **Deterministic E[α*]:** E[α*] = 1 + ∫_1^∞ (1 − σ(α)) dα with σ from the series (pure-jump,
  so a sum over rationals or careful quadrature). Replaces the Monte Carlo value in the paper.
- **Speculative:** Beatty cut of the bivariate GF Σ C(n+k−1,k) xⁿ yᵏ as a route to σ(p/q) in
  closed form; would need the Banderier–Wallner Schur-polynomial machinery. Channel matches
  (lattice points under a rational line), but the boundary system already answers the question
  more cheaply. Low priority.

### Considered and rejected

- Lower bound C ≥ (1 − μ(α))/2 from the entropy bound in the series: valid but far weaker than
  the paper's (1 − ρ₀^α)/2 (0.078 vs 0.309 at α = 2). Dropped.

## Scripts

- `scripts/01_allwalks_vs_diagonal.wl` — DP: meanders from (0,0), from (1,0), diagonal; slopes 2, 3/2, 1.
- `scripts/02_spitzer_formula.wl` — Sparre Andersen series for σ, σ⁻; C at 2, 3, 3/2, 5/2, √2, √3, φ, π; J(2), J(3/2); ratio series check (H1–H4).
- `scripts/03_jump_ratio_algebraic.wl` — σ/σ⁻(k) = 2ρ_k for k = 2..5, J(k) closed form, degree-6 identification at 3/2, B₃(1/8) = √5 − 1 (H5–H8).
- `scripts/04_kappa_equals_C.wl` — J/b vs C⁻ vs C(α) along convergents of φ and √2 (H9).
- `scripts/05_algebraic_crosscheck_32.wl` — exact RootReduce cross-check of the 3/2 polynomial; palindromic-remark check.
- `scripts/06_ratio_minpolys.wl` — LLL survey of minimal polynomials of σ/σ⁻ for 16 slopes (degree cap 24).
- `scripts/07_bizley_identity.wl` — jump-ratio series = Bizley's path-count GF (formal identity to t⁸, numeric checks).
- `scripts/08_series_highprec.wl` — 50-digit series values (φ, √2, √3, e, π, Bessel ratio); reproduces the paper's 45-digit DP values.
- `scripts/09_revision_checks.wl` — checks of the fresh mathematics in the revision (see below).
- `scripts/*.out` — saved outputs.

## 10. Review checks of the revision (`scripts/09_revision_checks.wl`)

- **Algebraicity route (Banderier–Flajolet excursions), slope 3/2:** kernel z u⁵ − u² + z = 0
  for steps +3 (right), −2 (up); E(z) = −u₁u₂/z expands to 1 + 2z⁵ + 23z¹⁰ + 377z¹⁵ + 7229z²⁰ +
  151491z²⁵, exactly Bizley's Φ_k; at z = 1/2 there are exactly two small roots, E(1/2) agrees
  with σ/σ̃(3/2) to 28 digits, and the minimal polynomial computed from the exact roots is
  x⁶ + 2x⁵ + 16x³ + 32x − 64. Independent confirmation of Theorem [jump ratio = Bizley] and of
  the algebraicity argument.
- **Theorem [Exact jump]:** ε(p/q) = J/(b C⁻) − 1 ≥ 0 at all 11 convergents tested;
  ε/(√q μ^q) decreases 0.74 → 0.04 (bound B√q μ^q holds with B < 1);
  ε/(μ^q/2^{3/2}) → 1.05 at 55/34 and 99/70 (the m = 2 term dominates, as claimed).
- **Theorems [Left limit], [Right flatness]:** for 3/2, 2, 5/3 and ε = 1/(qK), K = 10, 20, 40,
  the first index at which the two series differ is ≥ N + 1 (theorem claims ≥ N), and the actual
  differences are 10²–10³ times smaller than the bounds μ^N/(N(1−μ)) (Chernoff is loose,
  bound valid).
- **Sparre Andersen identity itself** (`scripts/10_sparre_andersen_formal.wl`): for α = 2, 3/2,
  5/3 the ladder-epoch distributions computed by exact rational DP satisfy
  1 − Σ P(τ⁺ = n)sⁿ = exp(−Σ sⁿ/n·P(S_n > αn)) and the weak version with ≥, coefficient by
  coefficient to order 40. The content of the cited theorem is thus verified for the walks
  used; only the attribution (Feller II, XII.7) is a library matter.
- **Uniform Stirling constants:** made explicit in the paper's proof via Robbins' bounds
  e^{1/(12n+1)} < n!/(√(2πn)(n/e)ⁿ) < e^{1/(12n)} (commit after e6db80c).
