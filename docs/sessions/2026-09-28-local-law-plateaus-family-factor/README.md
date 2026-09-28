# 2026-09-28 (evening) — The gated item: $q_\mp(\alpha,\varepsilon)$ in closed form per plateau, and the increment of $C$ as an exact family sum

**Provenance:** the first "Open (gated)" item of
[`2026-09-28-one-sided-approximation-literature-dsl`](../2026-09-28-one-sided-approximation-literature-dsl/README.md):
"$q_\mp(\alpha,\varepsilon)$ of the sharp local law is the DSL preimage / Farey-fan quantity — check whether
the fan gives $q_\mp$ in closed form per plateau before use." Jan: "please dig into the first gated item."
**Paper touched:** `docs/papers/lattice-paths-beatty-barrier.tex` — applied after the session (Jan's go-ahead):
Proposition [Plateaus of the local law] (`prop:plateau`) and Remark [The family factor, and a rational
normalization] after Corollary [Sharp local law at irrationals]; the old remark's "$\approx 3J(r^*)$" now points there.
**Paclet:** `BeattyBarrierPlateau[alpha, eps]` (§4a), 6 new tests in `Tests/BeattyBarrier.wlt` (98/98 pass).
**Builds on:** [`2026-09-22-irrational-slopes-local-law`](../2026-09-22-irrational-slopes-local-law/README.md)
(weak and strong local law; the "bounded factor $1/(1-\mu^9)$" observed on the Liouville-type slope,
attributed there to a semiconvergent family "only partly inside the interval").
**Scripts:** [`scripts/01_plateaus.py`](scripts/01_plateaus.py) (exact rational arithmetic, H1),
[`scripts/02_family_sum.wls`](scripts/02_family_sum.wls) and
[`scripts/03_family_sum_liouville.wls`](scripts/03_family_sum_liouville.wls) (kernel, H2; machinery copied
from `2026-09-22/scripts/01_local_law.wl`).

---

## 0. Gate-check

- **Channel match.** The local law asks which rational's jump dominates $C(\alpha)-C(\alpha-\varepsilon)$;
  the digital-line preimage asks which slopes are compatible with a digital segment of length $N$. Both are
  "smallest denominator in an interval at $\alpha$", so the channels match.
- **Wrapper check.** The Farey fan (Sivignon et al. 2014) is the finite-segment, rational-slope version. For
  an irrational $\alpha$ the answer should follow from elementary continued-fraction theory with no fan at
  all. So the honest question is: does $q_\mp(\varepsilon)$ have an explicit closed form per plateau, and does
  that closed form explain a number the 2026-09-22 session left unexplained? It left one: the bounded factor.
- **Verdict:** proceed, but expect "elementary, no fan needed" — which is what happened.

## 1. Pre-registered hypotheses (verbatim, written before any computation)

- **H1 (plateaus, expected to be a theorem):** $q_-(\varepsilon)$ equals $q_{n-1}+m\,q_n$ exactly on the
  plateau $\varepsilon\in(d_{n,m},\,d_{n,m-1}]$, where
  $$d_{n,m}=\frac{\zeta_{n+1}-m}{(q_n\zeta_{n+1}+q_{n-1})(q_{n-1}+m\,q_n)}$$
  is the distance of the $m$-th lower semiconvergent at level $n$ and $\zeta_{n+1}=[a_{n+1};a_{n+2},\dots]$
  is the complete quotient; likewise $q_+$ with the levels of the other parity. *Falsified by* any
  $\varepsilon$ where a brute-force Stern–Brocot search for the smallest denominator in the interval disagrees.
- **H2 (family factor):** inside a plateau the increment $D_-(\varepsilon)$ is the sum of the jumps at the
  remaining members of the semiconvergent family, whose denominators step by $q_n$, so
  $D_-(\varepsilon)/J(s_{m^*})$ equals the truncated geometric sum $\sum_{i=0}^{K}\mu^{iq_n}$ up to a factor
  $1+O(1/q)$. For an infinite family this is $1/(1-\mu^{q_n})$, which for $q_2=9$ is exactly the factor $3$
  observed on 2026-09-22. *Falsified if* the ratio deviates from the truncated sum by more than the polynomial
  prefactor allows.

## 2. H1 ✅ — the plateaus, exactly

**Argument (one paragraph, makes H1 a theorem).** Let $L_1<L_2<\dots$ be the best approximations of
$\alpha$ from below, i.e. the lower semiconvergents, with increasing denominators and decreasing distances.
Let $L_j$ be the first with $\alpha-L_j<\varepsilon$. If some $p/q\in(\alpha-\varepsilon,\alpha)$ had
$q<q(L_j)$, the best lower approximation with denominator $\le q$ — some $L_i$, $i<j$ — would be at least as
close, hence inside the interval, contradicting the minimality of $j$. So
$q_-(\varepsilon)=q(L_j)$, a staircase whose steps are the semiconvergent distances. With
$\alpha=(p_n\zeta_{n+1}+p_{n-1})/(q_n\zeta_{n+1}+q_{n-1})$ and
$s_m=(p_{n-1}+mp_n)/(q_{n-1}+mq_n)$ the determinant identity gives $|\alpha-s_m|=d_{n,m}$ above, for
$m=0,\dots,a_{n+1}$ ($m=a_{n+1}$ is the next convergent). The same on the upper side. No Farey fan is
involved: the fan is this staircase read for a rational slope.

**Check** (`01_plateaus.py`; $\alpha$ a rational proxy from 40–60 partial quotients, exact `Fraction`
arithmetic, brute force = simplest-rational-in-an-open-interval; grid $10^{-j/4}$ plus points $10^{-6}$
relative inside and outside every plateau boundary):

| $\alpha$ | $d_{n,m}=|\alpha-s_m|$ as rationals | grid points | $q_-$ mismatches | $q_+$ mismatches | first lower plateaus |
|---|---|---|---|---|---|
| $\varphi$ | identical | 126 | 0 | 0 | 2, 5, 13, 34, 89, 233 |
| $\sqrt2$ | identical | 132 | 0 | 0 | 3, 5, 17, 29, 99, 169 |
| $e$ | identical | 174 | 0 | 0 | 2, 3, 7, 39, 110, 181 |
| $\alpha_L$ (2026-09-22) | identical | 138 | 0 | 0 | 3, 5, 7, 9, 740, 1471 |
| random quotients $\le9$ | identical | 162 | 0 | 0 | 2, 3, 10, 17, 24, 31 |
| $[1;1,30,1,1,\dots]$ | identical | 174 | 0 | 0 | 2, 3, 4, 5, 6, 7 |

The Liouville-type row shows the two regimes of the 2026-09-22 session in one line: plateaus $3,5,7,9$
(step $q_1=2$, the family under $a_2=4$), then $740,1471,2202,\dots$ (step $q_3=731$, the family under
$a_4=534361$), i.e. $q_-\asymp1/(q_3\,\varepsilon)$ — the "far side smoother than generic, exponent $\to1$"
observation is the closed form $d_{3,m}\approx1/(q_3\,(q_2+mq_3))$ read backwards.

## 3. H2 — the increment is the exact family sum; the geometric series is its large-$q$ shadow

Setting: $C$ is pure jump, $D_-(\varepsilon)=\sum_{r\in(\alpha-\varepsilon,\alpha)}J(r)$ exactly (paper,
Theorem [Pure jump]). Split the sum into the family members $s_{m^*},s_{m^*+1},\dots,s_{a_{n+1}}$ inside the
interval and *everything else* (rationals in the interval that are not best approximations, plus the next
levels). Test slope: $\alpha=[1;1,30,1,1,\dots]$, level-1 family $s_m=(1+2m)/(1+m)$, $m=1..30$, step
$q_1=1$, $\mu(\alpha)=0.8514$, $1/(1-\mu)=6.73$. Exact jumps $J(s)=C(s)-C^-(s)$ from the paclet
(`"Barrier"->"Strict"`), increments from the Sparre Andersen difference, 30 digits
(`02_family_sum.wls`, first block), $\varepsilon$ at the log-midpoint of each plateau:

| $m^*$ | $q_-$ | $D_-/J(s_{m^*})$ | family sum $/J$ | $\sum\mu^{i}$ | $\sum\mu^{i}(q/q_i)^{3/2}$ | others $/D_-$ | $\mu^{q}$ |
|---|---|---|---|---|---|---|---|
| 1 | 2 | 5.53 | 2.02 | 6.68 | 2.23 | 0.64 | 0.72 |
| 2 | 3 | 3.94 | 2.36 | 6.67 | 2.65 | 0.40 | 0.62 |
| 5 | 6 | 3.88 | 3.19 | 6.63 | 3.49 | 0.18 | 0.38 |
| 10 | 11 | 4.27 | 4.00 | 6.50 | 4.24 | 0.063 | 0.17 |
| 20 | 21 | 4.441 | 4.408 | 5.58 | 4.55 | 0.0074 | 0.034 |
| 25 | 26 | 3.688 | 3.674 | 4.17 | 3.75 | 0.0036 | 0.015 |
| 28 | 29 | 2.450 | 2.444 | 2.58 | 2.47 | 0.0025 | 0.0094 |
| 29 | 30 | 1.807 | 1.803 | 1.85 | 1.81 | 0.0022 | 0.0080 |
| 30 | 31 | 1.002 | 1.000 | 1.00 | 1.00 | 0.0020 | 0.0068 |

Reading:

1. **The exact family sum is the increment**, to $2\cdot10^{-3}$ from $q=21$ on; the "others" share falls
   like $\mu^{q}$ (a factor $2$–$3$ below $\mu^q$ itself) and bottoms out at $2\cdot10^{-3}$, which is the
   *next-level* family ($q_2+q_3=63$, $\mu^{32}\approx0.006$) — i.e. the same mechanism one level down.
2. **The bare geometric series is wrong by up to 27 %** (row $q=21$: $5.58$ vs $4.41$) because the
   exact-jump prefactor $q^{-3/2}$ is not constant across a family whose denominators run from $q$ to
   $q+Kq_n$. With the prefactor, $\sum_i\mu^{iq_n}(q/(q+iq_n))^{3/2}$ is within $3$ % from $q=11$ and
   within $1$ % from $q=29$; the residue is the $1+O(1/q)$ of the jump law and the drift of $C^-(s_i)$.
3. **The factor is a sawtooth inside every level**, not a constant: it is $\approx\sum_{i\le K}\mu^{iq_n}(\cdot)$
   with $K=a_{n+1}-m^*$ remaining members, so it starts near $1/(1-\mu^{q_n})$ (times the prefactor
   correction) at the head of a family and decays to exactly $1$ at the convergent that closes it. For
   bounded type it is visible only where $q_n$ is small (the first levels) — which is why the 2026-09-22
   strong law held at $q=1597,985,1001$ with no trace of it.

**H2 status:** ✅ in the corrected form (exact family sum + prefactor-corrected geometric approximation);
the literal pre-registered form "$\sum\mu^{iq_n}$ up to $1+O(1/q)$" is ❌ for small $q$ (the prefactor is
$O(1)$, not $1+O(1/q)$, when $Kq_n$ is comparable to $q$) and ✅ only in the regime $Kq_n\ll q$.

### 3a. The Liouville-type slope of 2026-09-22 (level-2 family $(3+13m)/(2+9m)$ above $\alpha$, step 9)

Same machinery, 20 digits, jumps cached for $m\ge45$ (`03_family_sum_liouville.wls`, output in
`scripts/03_output.txt`); $\mu(\alpha_L)=0.96016$, $1/(1-\mu^9)=3.2634$; $\varepsilon$ at the
log-midpoint of each plateau, i.e. inside the range $[10^{-5},10^{-4}]$ where the 2026-09-22 session
measured the residual "$3.14$ against predicted $3.27$":

| $m^*$ | $q_+$ | $\varepsilon$ | $D_+/J(s_{m^*})$ | family sum $/J$ | $1/(1-\mu^9)$ truncated | with $(q/q_i)^{3/2}$ | others $/D_+$ |
|---|---|---|---|---|---|---|---|
| 49 | 443 | $1.0\cdot10^{-4}$ | 3.066473456 | 3.066473450 | 3.2634 | 3.0650 | $2\cdot10^{-9}$ |
| 55 | 497 | $7.4\cdot10^{-5}$ | 3.085744146 | 3.085744146 | 3.2633 | 3.0842 | $<10^{-9}$ |
| 60 | 542 | $5.5\cdot10^{-5}$ | 3.098655357 | 3.098655357 | 3.2624 | 3.0971 | $<10^{-9}$ |
| 65 | 587 | $3.9\cdot10^{-5}$ | 3.106427125 | 3.106427125 | 3.2570 | 3.1049 | $<10^{-9}$ |
| 70 | 632 | $2.5\cdot10^{-5}$ | 3.090114595 | 3.090114595 | 3.2230 | 3.0887 | $<10^{-9}$ |
| 75 | 677 | $1.3\cdot10^{-5}$ | 2.917226332 | 2.917226332 | 3.0115 | 2.9161 | $<10^{-9}$ |
| 78 | 704 | $6.8\cdot10^{-6}$ | 2.459574974 | 2.459574974 | 2.5083 | 2.4590 | $<10^{-9}$ |
| 80 | 722 | $2.7\cdot10^{-6}$ | 1.680963599 | 1.680963599 | 1.6936 | 1.6808 | $<10^{-9}$ |
| 81 | 731 | $2.6\cdot10^{-9}$ | 1.00000000000004 | 1.0000000000000 | 1 | 1 | $4\cdot10^{-14}$ |

- The increment **is** the family sum, to $10^{-9}$ (the "others" are $\mu^{q}$-suppressed with
  $q\ge443$, versus $2\cdot10^{-3}$ on the bounded-type slope with $q\le31$).
- The factor is the predicted sawtooth: it *rises* from $3.066$ to $3.106$ while the prefactor drift
  competes with the shrinking tail, then falls to exactly $1$ at the convergent $p_3/q_3$ ($q=731$).
- $1/(1-\mu^9)=3.263$ was the 2026-09-22 prediction; the $6$ % gap to the observed $\approx3.1$ is the
  $(q/q_i)^{3/2}$ prefactor across a family whose denominators run from $443$ to $731$, not a "partial
  family": with the prefactor the geometric approximation is within $0.05$ % everywhere in the table.

## 4. What this gives the paper (applied as `prop:plateau`, in the prefactor-free form of §4a)

A remark after Corollary [Sharp local law at irrationals]:

> *Plateaus and the family factor.* $q_\mp(\alpha,\varepsilon)$ is the staircase of the denominators of the
> best one-sided approximations of $\alpha$: on $\varepsilon\in(d_{n,m},d_{n,m-1}]$ it equals $q_{n-1}+mq_n$,
> with $d_{n,m}$ as in §2. On that plateau
> $$C(\alpha)-C(\alpha-\varepsilon)=\sum_{i=0}^{a_{n+1}-m}J\!\left(\frac{p_{n-1}+(m+i)p_n}{q_{n-1}+(m+i)q_n}\right)\bigl(1+O(\mu^{q})\bigr)
> =J(s_{n,m})\Bigl[\sum_{i=0}^{a_{n+1}-m}\mu^{iq_n}\Bigl(\frac{q}{q+iq_n}\Bigr)^{3/2}\Bigr]\bigl(1+O(1/q)\bigr),$$
> so the $O(\log q)$ term of the corollary contains a bounded factor between $1$ and
> $1/(1-\mu^{q_n})$ that decays to $1$ along each family and is invisible for bounded type once $q_n$ is
> large. The strong form of the law is the case $a_{n+1}-m=0$ or $\mu^{q_n}\ll1$.

Everything in it is either the one-paragraph argument of §2 or the exact pure-jump decomposition; the only
analytic input is the exact jump asymptotic already in the paper.

## 4a. The rise of a plateau in closed form, and what is rational ✅ + 🔬

Jan's follow-up: "a closed form for the rise of a given plateau — usable directly or paclet ready?" and "is
there any normalization of the coordinates or of the fractal-like ranges of $C$ that makes the values
rational?"

**Closed form.** Using the paper's leading jump term $b(p/q) = \binom{p+q-1}{p}2^{-(p+q)}/q$ (the first term of
$\Lambda$ in Theorem [Exact jump]) instead of the asymptotic prefactor:
$$\frac{C(\alpha)-C(\alpha-\varepsilon)}{C(\alpha)} \;=\; \sum_{i=0}^{a_{n+1}-m} b(s_{n,m+i})\,\bigl(1+O(\mu^{q-q_n})\bigr)$$
on the plateau of §2. The error exponent is $q-q_n$, not $q$: every non-family rational of the interval has
denominator $\ge 2q-q_n$ (Farey neighbours between members; next level beyond the convergent; and the part
$(s_{n,m-1},s_{n,m})$ of the interval). Checked against direct Sparre Andersen increments
(`scripts/04_rational_leading_term.wls`, output `04_output.txt`):

| slope | $q$ | $q-q_n$ | relative error of $C\sum b$ | $\mu^{q-q_n}$ |
|---|---|---|---|---|
| $[1;1,30,1,\dots]$ left | 6 | 5 | 0.39 | 0.45 |
| | 21 | 20 | 0.016 | 0.040 |
| | 31 | 30 | 0.0045 | 0.0080 |
| $\alpha_L$ right | 443 | 434 | $5.5\cdot10^{-9}$ | $2\cdot10^{-8}$ |
| | 722 | 713 | $8.1\cdot10^{-14}$ | $3\cdot10^{-13}$ |

**Paclet.** `BeattyBarrierPlateau[alpha, eps]` (signed `eps`: left for $<0$) returns the plateau
$\{d_{n,m}, d'\}$, $q$, the rational $s_{n,m}$, level, index, step, family size, `RiseRational` $=\sum b$
(exact), `Rise` $= C(\alpha)\sum b$, `LogRise` (plateaus deep enough to underflow, $q \approx 7\cdot10^{14}$ at
$\sqrt2$, $\varepsilon = 10^{-30}$, in 2 s), and `ErrorScale` $=\mu^{q-q_n}$. Level search by bisection in $m$,
so $a_{n+1}$ of any size is fine; Stirling for $p+q > 20000$. Tests: staircase = brute force ($\sqrt2, e, \pi$,
both sides, 10 scales), `Rise` vs the direct difference of `BeattyBarrierConstant` within `ErrorScale`, the
exact rational at $\varphi$, the deep-plateau log path.

**Rational normalizations — the honest list.**
1. *Pointwise at irrational slopes: none.* $C(\alpha)$ is transcendental for all but countably many $\alpha$
   (Corollary [Transcendence for all but countably many slopes]); an algebraic normalization $f$ with
   $f(C(\alpha))\in\mathbb Q$ would make $C(\alpha)$ algebraic. Only a transcendental, $\alpha$-dependent
   reparametrization could, and that is decoration.
2. *At rational slopes: Galois averaging.* $C(p/q)$ is algebraic of degree $\binom{p+q-1}{q}$ with trace
   $\binom{p+q}{q}$ and norm $(p-q)^{\binom{p+q-2}{q-1}}$ — both already in the paper (Remark [The polynomial
   in closed form], Corollary [Norm of the subset products]); rechecked on 13 slopes. So $C(p/q)$ is a unit
   iff $p=q+1$. Averaging over conjugates is the rational normalization, and it forgets which conjugate is $C$.
3. *The plateau ranges: yes, to exponential accuracy.* The normalized rise $D/C(\alpha)$ is the finite rational
   $\sum b(s_{n,m+i})$ up to relative $O(\mu^{q-q_n})$ (above). The fractal-like ranges carry rational data;
   the base point $C(\alpha)$ does not.
4. *Log coordinate.* $-\log 2C(\alpha) = \sum_n P(S_n > \alpha n)/n$ is a series of rationals, and
   $\log(C/C^-)$ at a rational is $\Lambda = \sum_m P(S_{mq}=mp)/(mq)$, again rationals term by term; no finite
   truncation is exact.
5. *Finite horizon.* `BeattyBarrierSurvival[alpha, n]` is an exact dyadic rational for every $n$ and decreases
   to $2C(\alpha)$.

## 5. Self-adversarial

- **Is H1 new?** No: it is Khinchin's best-approximation theory plus the determinant identity. What is new
  for the paper is only the *statement* that the corollary's $q_\mp$ is this staircase, with the boundaries
  written out; the 2026-09-22 session had it for $\varphi$ (Fibonacci) and inferred the rest.
- **Was the Farey fan needed?** No. The gated item's premise ("the DSL preimage quantity") was a true
  identification but a detour: the fan is the rational-slope picture of the same staircase. Recorded so the
  item is not reopened.
- **Is H2 a fit?** No free parameters: $\mu(\alpha)$, the step $q_n$, the family length and the exact
  jumps are all fixed by $\alpha$; the table compares two independently computed numbers ($D$ from the
  Sparre Andersen difference, the family sum from $C-C^-$ at rationals).
- **Precision.** 30 digits (bounded-type slope) and 20 (Liouville-type); the smallest quantity compared,
  others$/D$, is $2\cdot10^{-3}$, far above the truncation error.
- **Scope.** Two slopes, one family each; the mechanism is generic but the numbers are not a proof.

## 6. Considered and rejected

- Using the Farey-fan / preimage algorithms to *compute* $q_\mp$: pointless for irrationals, the staircase
  is explicit (§2).
- A closed form for the *whole* $D_\mp(\varepsilon)$ including the "others": they are the next-level family
  plus non-best rationals, a sum over the Stern–Brocot subtree with $\mu^{q}$ weights; a nested version of
  §4, no closed form beyond that.

## 7. Open (gated)

None new.
