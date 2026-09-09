# C(α) at irrational slopes: countability argument and an LLL test (2026-09-09)

**Trigger.** Jan asked whether algebraicity of C(α) at irrational α could be
disproved by cardinality. It can, generically: C is strictly increasing
(positive jump at every rational, Theorem ballotjump of
`lattice-paths-beatty-barrier.tex`), hence injective, so
{α : C(α) algebraic} is at most countable. Written into the paper as
Corollary countable. This says nothing about C(φ) individually.

## Hypotheses (pre-registered, BEFORE running the script)

**H-T1 (no low-degree relation).** C(φ) and C(√2), computed to ≥ 45 correct
digits by exact dynamic programming of the free gap walk with the irrational
staircase, admit no algebraic relation of degree ≤ 12 with coefficient height
≤ 10^3 (RootApproximant / LLL). Expected under transcendence. Falsifier: a
polynomial of degree d ≤ 12 and height H with d·log10(H) well below the
available precision (say ≤ 25 for 45 digits) — that would be a candidate
identity to be verified at higher precision, not a proof.

**H-T2 (control).** A random 45-digit number produces heights of order
10^{45/(d+1)} at every degree d; C(φ) and C(√2) behave the same way.

**H-T3 (sanity).** The DP value of C(φ) agrees with the value 0.26934 quoted in
the paper (from convergent extrapolation) to 5 digits, and C(√2) with the
ladder values of June 2026 (C(17/12) = 0.2119306 from above, C(41/29) =
0.2108663 from below, so C(√2) ∈ (0.21087, 0.21193)).

Method: sigma(α) = 1 − Σ_{x ≤ M} F_x with the rigorous tail
Σ_{x > M} F_x ≤ e^{θ*} μ^{M+2}/(1−μ) (Theorem rate, c_0 = 0); C = sigma/2.
M = 1500 for φ (μ = 0.92905, tail ~ 1e-48), M = 3000 for √2 (μ = 0.96492,
tail ~ 1e-46).

## Status

**H-T1 ✅ CONFIRMED** (`scripts/01_high_precision_C_phi.wl`): no relation of
degree ≤ 12 with height < 10^3 for C(φ) or C(√2) at 45 digits; heights scale
like 10^{45/(d+1)}.

**H-T2 ✅ CONFIRMED**: random control behaves identically; algebraic control
(root of x³ − 3x + 1) is recovered with height 3 at degree 3.

**H-T3 ⚠️ PARTIAL → PAPER ERRATUM**: C(√2) = 0.2108681746 lies between
C(41/29) = 0.2108663 and C(17/12) = 0.2119306 as it must (my README interval
"0.21087" was a rounding slip). But C(φ) = 0.268433656297… ≠ the paper's quoted
0.26934. `scripts/02_dp_vs_boundary_system.wl` settles it: the DP matches the
exact boundary-system C(p/q) to 22–38 digits at seven rational slopes, and the
Fibonacci convergents bracket C(φ): C(144/89) = 0.26843365629673 < C(φ) <
C(89/55) = 0.26843588. The quoted 0.26934 was wrong (digit transposition of
0.26843), and the convergent-error table of the bridge paper (built on it) was
wrong too. Fixed in `lattice-paths-beatty-barrier.tex` (Example phi-conv
recomputed by `scripts/03_convergent_tables.wl`, Bessel example by
`03b_bessel_table.wl`).

### Countability corollary (✅ PROVEN, in the paper as Corollary countable)

C strictly increasing ⟹ injective ⟹ {α : C(α) algebraic} countable. Says
nothing about individual α.

### Smooth upper bound PROVEN (Jan's follow-up question, same session)

Jan asked whether the smooth-envelope conjecture C ≤ 1 − ρ₀(α) was worth an
attempt. Reading the paper's own proof of the weaker ρ₀^{α+2} bound: it used
the event {σ_t ≤ −1} for the smooth gap σ_t = α(τ_t+1) − u_t, but actual ruin
is exactly {σ_t < 0} because s_t = ⌊σ_t⌋ (u integer). With the correct stopping
time the overshoot is σ_T ∈ [−1, 0), and the same martingale ρ₀^{σ_t} gives

    ρ₀^{α+1} ≤ ρ(α) < ρ₀^α,  i.e.  (1 − ρ₀^α)/2 < C(α) ≤ 1 − ρ₀(α),

equality on the right iff α integer (σ_{T−1} = 0 always iff σ integer-valued).
`scripts/04_smooth_bound_check.wl`: all 90 coprime slopes with q ≤ 7 satisfy
both inequalities, equality at integers, relative slack 0.04–0.44 elsewhere.

**Smooth band (Jan's second guess, ✅ PROVEN):** the lower curve
L(α) = (1 − ρ₀^α)/2 is attained by the *left limits* at integers,
C⁻(k) = L(k) (Corollary integer), and the same martingale on the sharpened
walk gives L ≤ C⁻ ≤ C ≤ U everywhere with equalities only at integers:
L and U are the analytic interpolations of the left limits and of the values
at integers, and every integer jump goes exactly from L(k) to U(k), size
(1 − ρ₀)ρ₀^k/2. Script 04 (second part): L ≤ C⁻ on all 90 slopes, min relative
gap 0.0018 at 41/7. Written as Theorem smooth upper bound + Corollary band.

### Open

- κ(α) limit, c₁(α) closed form (unchanged).
- Algebraicity of C(φ): countable exceptional set; LLL negative to degree 12.
- Tighter smooth bounds touching C at half-integers etc. would need a
  phase-dependent (period-q) martingale; speculative.

### Files

- `scripts/01_high_precision_C_phi.wl`, `01_output.txt` — DP values, LLL test.
- `scripts/02_dp_vs_boundary_system.wl`, `02_output.txt` — DP vs exact C(p/q).
- `scripts/03_convergent_tables.wl` (φ family; killed before the Bessel part),
  `scripts/03b_bessel_table.wl`, `03b_output.txt` — corrected example tables.
- `scripts/04_smooth_bound_check.wl`, `04_output.txt` — two-sided bound and
  left-limit check.
- `scripts/05_figure_band.wl` → `docs/papers/figures/C-alpha-band.tex` (linear
  $C$, used in the paper as Figure 2); `scripts/05b_figure_band_log.wl` →
  `docs/papers/figures/C-alpha-band-log.tex` (ruin coordinate $-\ln\rho$, not
  used in the paper). Renderings: `figures/C-alpha-band.png`,
  `figures/C-alpha-band-log.png`. In the ruin coordinate the band is the strip
  $\alpha\theta_L < -\ln\rho \le (\alpha+1)\theta_L$, $\theta_L = -\ln\rho_0 \to \ln 2$,
  so every integer jump spans the full width and the ladder is uniform; in $C$
  the band shrinks like $2^{-\alpha}$. Jan chose to keep the linear version in
  the paper and both renderings in the session.

## Normalized position in the band (Jan's third question)

Define t(α) = (C(α) − L(α))/(U(α) − L(α)) ∈ [0, 1] and t⁻ likewise for C⁻.
From the proof, t = (1 − ρ/ρ₀^α)/(1 − ρ₀) and ρ₀^α/ρ = E[ρ₀^{σ_T} | ruin]
= ρ₀^{−1} E[ρ₀^{f} | ruin] with f = σ_{T−1} ∈ [0,1) the fractional height of the
smooth gap just before the ruinous up-step. So t is a functional of the law of
f at ruin; t = 1 iff f ≡ 0 (integers, right value), t = 0 iff C = L (integer
left limits).

**Hypotheses (pre-registered BEFORE running `scripts/06_normalized_band.wl`):**

- **H-N1 (column-1 heuristic).** Ruin in column 1 has f = {α}; if all ruin
  happened there, t = h(α) := (1 − ρ₀^{1−{α}})/(1 − ρ₀). Prediction: t(p/q) lies
  above h(α) (later columns have larger f on average? unclear — record the
  sign) and the deviation shrinks with α because ruin concentrates in column 1.
- **H-N2 (universal sawtooth).** As α → ∞ with {α} fixed, t(α) → 2 − 2^{{α}}
  (ρ₀ → 1/2 in h). Test: t(k + 1/2) → 2 − √2 = 0.5858, t(k + 1/3) → 2 − 2^{1/3}
  = 0.7401, t(k + 2/3) → 2 − 2^{2/3} = 0.4126 for k = 1..12. Observed so far:
  t(3/2) = 0.668, t(5/2) = 0.66 (from the paper's numbers), so the approach is
  from above.
- **H-N3 (t⁻ ≈ t at large α).** The normalized jump (t − t⁻) = J/(U − L) → 0 for
  non-integer rationals as α grows (J ≍ μ^q q^{-3/2} while U − L ≍ 2^{−α}), so
  the two point clouds merge except near integers.

Falsifiers: t(k+1/2) not converging to 0.586 (e.g. settling at 0.66); t not
monotone in {α} within unit intervals would refute the sawtooth picture.

**Results (`scripts/06_normalized_band.wl`, `06_output.txt`, `figures/normalized-band.png`):**

- **H-N2 ✅ CONFIRMED** (k ≤ 10; k ≥ 11 unreliable because the ρ₀ root finder
  hits its bracket at 0.5001): t(k+1/2) = 0.668, 0.663, 0.643, 0.624, 0.610,
  0.6005, 0.5944, 0.5907, 0.5885, 0.5873 → 2 − √2 = 0.5858; t(k+1/3) = 0.633 →
  0.7387 → 2 − 2^{1/3} = 0.7401 (from below); t(k+2/3) = 0.527 → 0.4137 →
  2 − 2^{2/3} = 0.4126 (from above). The normalized position tends to the
  universal sawtooth 2 − 2^{{α}}, i.e. asymptotically t depends on α only
  through its fractional part.
- **H-N1 mixed**: exactly half of the 183 non-integer slopes with q ≤ 12 lie
  above the column-1 curve h(α); the sign depends on {α} (above for {α} = 1/2,
  2/3, below for 1/3). The column-1 heuristic is the right limit but not a
  bound.
- **H-N3 ✅**: normalized jump t − t⁻ at k + 1/2 decays 0.32, 0.23, 0.16, 0.10,
  0.063, 0.037, 0.022, 0.012 for k = 1..8; the two clouds merge except near
  integers, where the jump spans the whole band.
- Range of t at non-integers with q ≤ 12 and α ≤ 5.1: 0.122 to 0.933.

Interpretation: t is a functional of the law of the fractional smooth-gap
height f at ruin; the sawtooth says that for large α ruin happens in column 1
with f = {α} and everything else is exponentially small. Not put in the paper
(figure kept in the session); could become a remark if the cleanup pass wants
one sentence on "what the band position measures".

## Integer shift α ↦ α + 1 (Jan's fourth question)

**Structure.** For slope α+1 the rise sequence is r_x + 1 in every column: the
same Sturmian word, the same q and phases, the master equation
(2t−1)^q = t^{p+2q} (p ↦ p+q), amplitudes with exponent r_m + 2. For the smooth
gap, σ(α+1) = σ(α) + (τ+1): every right-step brings one extra unit, i.e. cancels
one up-step. So the walks are structurally identical but the values are not
related by any exact functional equation (τ_k are distinct Pisot numbers).

**Pre-registered:** deviation of t(k+f) from the sawtooth limit 2 − 2^f decays
with ratio → 1/2 per unit shift (the extra unit of rise per column halves the
weight of every later-column ruin relative to column 1); the normalized jump
(t − t⁻)(k+f) decays with ratio → 2^{−(q−1)} (J shrinks by μ(α+1)^q/μ(α)^q → 2^{−q}
while the band width U − L halves).

**Results (`scripts/07_integer_shift.wl`, `07_output.txt`):** deviation ratios
per shift at k = 8→9: 0.561 (f = 1/2), 0.561 (1/3), 0.546 (1/4), all decreasing
toward 1/2 ✅. Normalized-jump ratios at k = 8→9: 0.559 (q = 2, predicted 0.5),
0.312 (q = 3, predicted 0.25), 0.174 (q = 4, predicted 0.125), all decreasing
toward the prediction with the expected polynomial lag ✅. So the unit intervals
are not exactly self-similar; each is the previous one up to a correction that
halves per shift, and all converge to the universal sawtooth 2 − 2^{{α}}, in which
only the integer jumps survive normalization.

## The random variable α* (Jan's "what is it good for" question)

Survival of the α-walk ⟺ u_t ≤ ⌊α(τ_t+1)⌋ ∀t ⟺ α ≥ u_t/(τ_t+1) ∀t, so
σ(α) = P(α* ≤ α) with **α* := max_t u_t/(τ_t+1)**, the maximal up/right ratio
of one fair random walk (geometrically: slope of the tangent from (−1, 0) to
the walk's upper convex hull). The max is attained (ratios → 1, sup > 1 a.s.),
hence α* ∈ ℚ a.s.; C = ½·CDF(α*), J(p/q) = ½ P(α* = p/q); the pure-jump theorem
and continuity at irrationals are immediate. Quantitative content survives:
atoms ≈ ballot numbers, exponential tails at rationals, smooth band = two-sided
Lundberg bound for P(α* > α).

**Pre-registered experiments (`scripts/08_alpha_star_mc.wl`):**

- **E1 (law of α*, Monte Carlo).** Empirical frequencies of α* over N fair
  walks match 2J(p/q) from the boundary systems for all coprime p/q ≤ 5 with
  q ≤ 6, within 3 MC standard errors. Predictions: P(α* = 2) = 0.1459,
  P(α* = 3/2) = 0.0546, P(α* = 3) = 0.0734, P(α* = 4/3) = 0.0276,
  P(α* = 5/3) = 0.0236, P(α* = 4) = 0.0349. Robust to the finite horizon (a late
  record can only be a slope close to 1).
- **E2 (denominator tail).** Heuristic from the ballot atoms with κ ~ q^{-1/2}
  near slope 1: P(den α* = q) ≍ q^{-3/2}, i.e. P(den α* ≥ Q) ≍ Q^{-1/2}, so
  E[den α*] = ∞. Test: log-log slope of the empirical tail of den(α*) within the
  horizon; falsifier: slope clearly different from −1/2 (e.g. −1 or −1/4).
- **E3 (argmax time).** The time T* at which the max ratio is attained has a
  heavy tail; prediction P(T* > n) ≍ n^{-1/2} (same mechanism: late records
  come from walks hugging the diagonal). Falsifier as in E2.
- **E4 (mass identity).** Σ_{p/q} 2J(p/q) = 1, i.e. the atoms exhaust the law;
  already supported by the June sum rule on an interval.

**Results (`scripts/08a_alpha_star_predictions.wl` → `08_predictions.tsv`,
`scripts/08b_alpha_star_mc.py` → `08_mc_counts_T600.json`, `08_mc_counts_T5000.json`,
outputs `08b_output_T*.txt`):**

- **E1 ✅ CONFIRMED.** N = 10⁶ walks, horizon 600: all 14 largest atoms within
  |z| < 2 of 2J(p/q): P(α* = 2) = 0.14604 vs 0.14590, 3 = 0.07304 vs 0.07334,
  3/2 = 0.05466 vs 0.05458, 4 = 0.03452 vs 0.03486, 4/3 = 0.02739 vs 0.02760,
  5/2 = 0.02417 vs 0.02414, 5/3 = 0.02357 vs 0.02354, 5 = 0.01672 vs 0.01673,
  5/4 = 0.01656 vs 0.01632, 7/4 = 0.01204 vs 0.01195, 7/3 = 0.01119 vs 0.01123,
  7/5 = 0.01131 vs 0.01111, 6/5 = 0.01066 vs 0.01063, 8/5 = 0.00930 vs 0.00926.
  This is an end-to-end check of Theorem 0 + left-limit closed form + the
  identification C = ½ CDF(α*), by plain simulation. Mean α* = 1.9115 (horizon
  5000), inside the band prediction [1.7497, 2.0993] from ρ₀^{α+1} ≤ ρ ≤ ρ₀^α.
  (The first run printed mean 3.48 because of a bug — unreduced numerator over
  reduced denominator — fixed; counts were unaffected.) The atom "1/1" seen at
  3% is a horizon artefact: α* > 1 a.s., but P(u − τ has not reached 2 by time
  T) ~ T^{-1/2}.
- **E2 ~ consistent, not decisive.** log₂ slopes of P(den α* ≥ Q): −0.38, −0.41,
  −0.40, −0.44, −0.45, −0.50, −0.55 for Q = 2…256 at horizon 5000, then the
  horizon cutoff (den ≤ 5001) steepens them. Compatible with the predicted
  exponent −1/2 approached from above; a sharp test needs horizon ≳ 10⁵ or
  importance sampling of late records.
- **E3 ~ consistent.** log₂ slopes of P(T* > n): −0.21, −0.28, −0.35, −0.39,
  −0.42, −0.45, −0.48, −0.52 for n = 2…512, then cutoff — approaching −1/2 as
  predicted.

**Applied to the paper (commit after 7d44efd):** restate C(α) = ½ P(α* ≤ α) with
α* = max_t u_t/(τ_t+1) (tangent slope from (−1,0) to the walk's hull); the
pure-jump theorem and irrational continuity become a two-line corollary, the
quantitative theorems become statements about the law of α*: atoms
2κ B(q,p)/2^{p+q}, exponential tails at rationals, Lundberg band for
P(α* > α), mean in [1.750, 2.099]. The Monte Carlo above is then the natural
"experimental section".
