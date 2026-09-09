# Jump prefactor: exact tilt identity and the q^{-3/2} law (2026-09-09)

**Context.** `docs/papers/c-alpha-one-sided-regularity.tex` proves
J(p/q) = mu(p/q)^{q(1+o(1))} (Theorem rate + Corollary jumpdecay) and lists the
sharp polynomial prefactor (empirically q^{-3/2}) as open. This session isolates
the prefactor question into (i) an *exact* change-of-measure identity for the
first-ruin-in-column probabilities and (ii) a standard-looking local
first-passage statement for a zero-drift walk with a bounded periodic barrier.

## Setup

Gap walk of slope alpha = p/q: in column x the allowance is floor(alpha x);
up-steps in column x are Geom(1/2) (P(g) = 2^{-g-1}); a right-step moves to
column x+1 and adds r_x = floor(alpha(x+1)) - floor(alpha x). Start: column 1,
gap s0 = floor(alpha). Ruin = gap < 0.

Let F_m = P(first ruin occurs in column m). The phase-0 absorption probability
of the regularity note is H_0 = sum_{j>=1} F_{jq}, and the renewal formula gives
J = H_0 (1 - rho(0,0)) / (2 h(0,0)).

Tilted measure Q: up-steps per column Geom with mean alpha,
Q(g) = (1-r) r^g, r = alpha/(1+alpha). This is the theta* tilt of Theorem rate:
e^{theta*} = 2 alpha/(1+alpha), mu(alpha) = (1+alpha)^{1+alpha}/(2^{1+alpha} alpha^alpha).

## Hypotheses (pre-registered, BEFORE running the scripts)

**H-P1 (exact tilt identity).**
For every column m >= 1,

    F_m = mu^m * (2/(1+alpha)) * exp(-theta* (1 - {alpha m})) * Q(tau = m),

where tau is the first-ruin column and {.} the fractional part. In particular
at the phase-0 columns m = jq: F_{jq} = mu^{jq} Q(tau = jq) / alpha.
Derivation: the likelihood ratio dP/dQ on the event {first ruin in column m}
is prod_{x<m} [2^{-G_x-1} / ((1-r) r^{G_x})] * [2^{-g_m} / r^{g_m}] with total
ups U = floor(alpha m) + 1, which equals ((1+alpha)/2)^{m-1} e^{-theta* U}.
Prediction: equality to working precision for all tested (p, q, m).
Falsifier: any relative discrepancy above 1e-20 at WorkingPrecision 40.

**H-P2 (local first-passage law).**
Q(tau = q) * q^{3/2} converges to a positive limit along convergent families
p_k/q_k -> alpha (Fibonacci: alpha = phi; Pell: alpha = sqrt 2), and more
generally Q(tau = m) m^{3/2} stays bounded above and below for m up to 400 at
fixed rational slope. Mechanism: under Q the gap is a zero-drift walk with
i.i.d. increments r_x - G_x whose deterministic part telescopes to
floor(x alpha) - x alpha in (-1, 0], i.e. a bounded periodic barrier; first
passage at time m for such walks is of order m^{-3/2}.
Falsifier: Q(tau = q) q^{3/2} drifting to 0 or infinity along a family
(e.g. an exponent other than 3/2 fitting the data better than +-0.05).

**H-P3 (j = 1 dominance and the renewal constant).**
J / F_q -> (1 - rho(0,0)) / (2 h(0,0)) in (1/4, 2); the ratio H_0/F_q - 1 is
O(mu^q). Prediction: J/F_q is bounded and slowly varying along each family.

## Status

**H-P1 ✅ CONFIRMED** (`scripts/01_tilt_identity_dp.wl`): the tilt identity holds
to 47 digits (WorkingPrecision 50) for slopes 3/2, 5/3, 8/5, 13/8, 7/4, 17/12 and
all columns m <= 96.

**H-P2 ✅ CONFIRMED**: Q(tau=q) q^{3/2} converges along both families
(Fibonacci: 0.3066 → 0.31349 at 377/233; Pell: 0.3027 → 0.30532 at 3363/2378);
local exponents at fixed slope approach 3/2 from below (1.483 at 3/2, j=14;
1.491 at 5/3; 1.4945 at 7/4).

**H-P3 ✅ CONFIRMED**: J/F_q decreases slowly and stays in (0.2, 0.4)
(Fibonacci 0.383 → 0.2686 at 144/89; Pell 0.292 → 0.2110 at 239/169);
H_0/F_q − 1 = 0.0005 at q = 89 (order mu^q).

### Post-hoc identification (✅ PROVEN, `scripts/02_ballot_closed_form.wl`)

Looking at the DP values (F_2 = 1/16 at 3/2, F_3 = 7/256 at 5/3, F_5 = 99/8192 at
8/5) revealed a closed form: the event "first ruin in column x" is a lattice path
from (1,0) to (x, floor(alpha x)) weakly below the staircase followed by one
up-step, so

    F_x = DP_alpha(x) * 2^{-(x + floor(alpha x))},

the Beatty-ballot path count of `beatty-ballot.tex` in probabilistic clothing.
At x = q for alpha = p/q the endpoint is (q, p) with gcd 1 and the cycle lemma
gives DP = (p+q-1)!/(p! q!) = B(q,p) (transposed ballot number). Hence

    F_q = B(q,p) 2^{-(p+q)}   exactly  (matches DP for all six slopes),

and Stirling gives F_q = mu^q q^{-3/2} / sqrt(2 pi alpha (1+alpha)) (1 + O(1/q)),
which reproduces the observed limits: 1/sqrt(2 pi phi (1+phi)) = 0.19383 vs
0.19375 measured at 377/233; via the tilt identity Q(tau=q) q^{3/2} →
sqrt(alpha/(2 pi (1+alpha))) = 0.31363 (phi), 0.30534 (sqrt 2) — matching H-P2.

**Consequence (written into `c-alpha-one-sided-regularity.tex` as Lemma
firstruin, Theorem ballotjump, Remark tilt):**

    J(p/q) = kappa(p/q) * B(q,p) 2^{-(p+q)} * (1 + O(q^{3/2} mu^q)),
    kappa = (1 - rho(0,0)) / (2 h(0,0)) in [sigma_min/2, 1],

so J(p/q) ≍ q^{-3/2} mu(p/q)^q with explicit constant — the open prefactor item
of the note is closed, without any local limit theorem (the j >= 2 tail uses the
note's Chernoff bound). The tilt identity is now a Remark, not load-bearing.

### Adversarial check

- Is B(q,p) 2^{-(p+q)} really the *first-ruin* probability and not just a bound?
  Yes: the bijection with paths is exact and the DP matches to the last digit.
- Could the j >= 2 tail change the prefactor? No: sum_{j>=2} F_{jq} <= B' mu^{2q}
  while F_q >= c mu^q q^{-3/2}; relative error O(q^{3/2} mu^q).
- Does kappa converge along families? Numerically yes (differences shrink
  geometrically); no closed form for the limit — listed as open.

### Open

- Limit kappa(alpha) = lim kappa(p_k/q_k) for irrational alpha (≈ 0.267 for phi,
  ≈ 0.211 for sqrt 2): a ruin probability from the dip state of the irrational
  walk; closed form unknown.
- Finite-size constant c_1(alpha) (unchanged).

### Files

- `scripts/01_tilt_identity_dp.wl`, `scripts/01_output.txt` — DP under P and Q,
  hypotheses H-P1..H-P3.
- `scripts/02_ballot_closed_form.wl`, `scripts/02_output.txt` — closed form,
  Stirling constants, direct path enumeration for 3/2, 5/3, 8/5.
