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
