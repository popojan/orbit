# 2026-09-22 — Irrational slopes: gate-check of the renormalisation idea, and the sharp local law of $C$ at an irrational

## 0. Provenance and gate-check

Jan (after the Galois detour): main direction = a defining equation for $C(\alpha)$ at
irrational $\alpha$ via the substitution self-similarity (paper open question 1); hint = the
log-periodic local structure at quadratic irrationals.

### Direction 1 (exact renormalisation) — gate-check FAILS on channel match; recorded, not run

The self-similarity is a property of the **barrier**, not of the **walk**:

- The Beatty sequence of $\varphi$ satisfies $\lfloor\varphi\lfloor\varphi n\rfloor\rfloor
  = \lfloor\varphi n\rfloor + n - 1$ (Wythoff), and the matrix $M^2 = \begin{pmatrix}1&1\\1&2
  \end{pmatrix}$ maps the sector $\{k > \varphi n\}$ into itself. But the Sparre Andersen weight
  $w(n,k) = P(S_n = k)/n = \frac{(n+k-1)!}{n!\,k!}2^{-(n+k)}$ is a fixed discrete law with no
  scaling symmetry: $w(M^2(n,k)) \approx w(n,k)^{\varphi^2}\cdot(\text{polynomial})$ only in the
  large-deviation regime, never exactly. So the sector decomposition $\Lambda(\varphi) =
  \sum_j \sum_{F} w\circ M^{2j}$ over a fundamental domain $F$ gives no closed functional
  equation; what the symmetry fixes exactly is the **sequence of scales** $q_k = F_k$.
- Transfer operators over Fibonacci blocks satisfy $T_{k+1} = T_kT_{k-1}$ exactly, but on the
  infinite gap space; the trace-map machinery of the Fibonacci Hamiltonian needs $SL(2)$
  matrices. Truncation gives substochastic $(G{+}1)\times(G{+}1)$ matrices with no polynomial
  invariant to expect.
- Kernel-root family along convergents: the trinomials $y^{F_{k+2}} - 2y^{F_k} + 1$ have no
  algebraic recursion in $k$; $C(p_k/q_k) = N_-(1)$ is a subleading Szegő-type constant of a
  root distribution that converges to the curve $\Gamma_\alpha = \{|2t-1| = |t|^{1+\alpha}\}$
  (2026-09-21 §15). Any functional of $\Gamma_\alpha$ is continuous in $\alpha$, while
  $C|_{\text{irrationals}}$ has no continuous extension to the rationals (left and right
  limits differ there) — so a defining formula must carry an **arithmetic** term, i.e. the
  continued fraction of $\alpha$, which is again the scale sequence.

**Verdict:** an exact algebraic defining equation is not expected for any irrational slope;
the content that survives is exactly the hint: the arithmetic of $\alpha$ enters through the
denominators of its best approximations. Considered and rejected as a compute target; the
reasoning is the deliverable. A speculative successor (not pursued today): a factorisation
$C(\alpha) = (\text{analytic in }\alpha)\times(\text{arithmetic in the CF of }\alpha)$, with
the smooth envelope $U$ as the analytic candidate.

### Direction 3 (the hint) — passes; sharpened into a theorem candidate

The paper's Theorem [Continuity at irrationals] gives the **upper bound**
$|\sigma(x) - \sigma(\alpha)| \le A\lambda^{m_*(\varepsilon)}$, where $m_*(\varepsilon)$ is
the first index where the Beatty sequences of $x$ and $\alpha$ differ. Two observations:
1. $m_*(\varepsilon) = q_\mp(\alpha,\varepsilon)$, the smallest denominator of a rational in
   $(\alpha-\varepsilon, \alpha)$ resp. $(\alpha, \alpha+\varepsilon]$: the floors first differ
   at the first $n$ that is the denominator of such a rational.
2. The **lower bound** of the same shape comes from the pure-jump structure: the interval
   contains the rational $r^* = p^*/q^*$ with $q^* = q_\mp$, and $C(\alpha) - C(\alpha \mp
   \varepsilon) \ge J(r^*) \asymp q^{*-3/2}\mu(r^*)^{q^*}$ (Theorem [Exact jump], uniform on
   compact intervals).

So the candidate theorem is the **sharp local law**
$$\log\frac{1}{|C(\alpha\mp\varepsilon) - C(\alpha)|} \;=\; q_\mp(\alpha,\varepsilon)\,
\log\frac{1}{\mu(\alpha)} \;+\; O(\log q_\mp(\alpha,\varepsilon)),$$
whose whole content about irrational slopes is the arithmetic function $q_\mp(\alpha,\cdot)$:
for a quadratic irrational $q_\mp(\varepsilon)\sqrt\varepsilon$ is log-periodic (for $\varphi$:
$q_-(\varepsilon) = F_k$ on the range between consecutive same-side convergents, period
$4\log\varphi$ in $\log\varepsilon$); for $\alpha$ with irrationality exponent $\omega$ the
local stretched exponent $\liminf \log\log(1/D)/\log(1/\varepsilon)$ drops to $1/\omega$;
for Liouville numbers $C$ is continuous but with no stretched-exponential modulus at all.

## 1. Pre-registered hypotheses (before running `scripts/01_local_law.wl`)

Notation: $D_-(\varepsilon) = C(\alpha) - C(\alpha-\varepsilon)$,
$D_+(\varepsilon) = C(\alpha+\varepsilon) - C(\alpha)$, both computed from the difference of
the Sparre Andersen series (only the columns where the floors differ contribute, exact column
law, 60 digits), $\mu(\alpha) = (\alpha+1)^{\alpha+1}/(2^{\alpha+1}\alpha^\alpha)$.

- **H1 (sharp law).** For $\alpha \in \{\varphi, \sqrt2, e\}$ and every $\varepsilon$ on the
  grid $10^{-j/4}$, $j = 4,\dots,24$ (both sides): $\bigl|\log(1/D_\mp) - q_\mp\log(1/\mu)\bigr|
  \le 2\log q_\mp + 5$. *Falsified by* a single grid point outside the bound, or by the ratio
  $\log(1/D_\mp)/(q_\mp\log(1/\mu))$ not tending to $1$.
- **H2 (log-periodicity at $\varphi$).** $q_-(\varphi,\varepsilon)$ takes only Fibonacci values
  and $q_-(\varepsilon)\sqrt\varepsilon$ oscillates within a fixed band of ratio $\varphi^2$;
  $q_+$ likewise on the other side. Hence $\log(1/D_\mp)\sqrt\varepsilon$ is log-periodic with
  period $4\log\varphi \approx 1.925$ in $\log\varepsilon$. *Falsified by* a non-Fibonacci
  $q_-$ or a band ratio $\ne \varphi^2$.
- **H3 ($e$, unbounded partial quotients).** The local exponent $\log q_\mp(e,\varepsilon)/
  \log(1/\varepsilon)$ dips visibly below $1/2$ at the scales of the large partial quotients
  $a_k = 2k$, and $D$ is correspondingly larger there than the $\varphi$ value at the same
  $\varepsilon$ would suggest. *Falsified by* the exponent staying within $[0.45, 0.55]$ across
  the grid.
- **H0 (direction 1, sanity of the negative).** The ratio $w(M^2(n,k))/w(n,k)^{\varphi^2}$ is not
  constant on the sector (varies by orders of magnitude on $n \le 30$). Trivial; recorded so the
  negative verdict has a number behind it.

## 2. Results — `scripts/01_local_law.wl` / `01_output.txt` (61 s), `02_refined_constant.wl` / `02_output.txt`

**H0 ✅.** $w(M^2(n,k))/w(n,k)^{\varphi^2}$ ranges from $6.3$ to $1.7\cdot10^{40}$ over the 1063
sector points with $n \le 30$: no scaling symmetry of the weight, as expected. Direction 1
stays dead.

**H1 ✅ CONFIRMED, and sharper than pre-registered.** On all $3 \times 21 \times 2$ grid points
the residual $\log(1/D_\mp) - q_\mp\log(1/\mu)$ stays below $0.72\,(2\log q_\mp + 5)$, and the
ratio $\log(1/D_\mp)/(q_\mp\log(1/\mu))$ decreases towards $1$ ($1.12$ at $q = 1597$ for
$\varphi$, $1.03$ at $q = 1001$ for $e$; slow because $\log(1/\mu(\varphi)) = 0.074$). Two
facts were not anticipated in this form:

1. **The increment is the single jump at the best one-sided rational**, to all digits shown:
   for a fixed $q_\mp$ the value $\log(1/D_\mp)$ is the same at every $\varepsilon$ on the
   plateau (e.g. $\varphi$, $q_- = 610$: $57.49781388$ at $\varepsilon = 10^{-5.5}$ and
   $10^{-6.0}$; $q_- = 233$: $28.29023684$ at three grid points) — the other rationals in
   $(\alpha-\varepsilon, \alpha)$ contribute below $10^{-10}$ relatively. Reason: between
   $r^*$ and the next rational on that side the denominators jump by at least the previous
   convergent denominator (Farey neighbours), so the next jump is smaller by
   $\mu^{\Theta(q^*)}$ for bounded type.
2. **The residual is $\tfrac32\log q^* + \log\bigl(\sqrt{2\pi\alpha(\alpha+1)}/C(\alpha)\bigr)$**,
   exactly the constant of Theorem [Exact jump] with $C^-(r^*) \to C(\alpha)$ (post-hoc
   identification, then checked in `02`; see the table there). By hand from `01`:
   $\varphi$, $q^* = 1597$: $14.020 - 1.5\cdot7.376 = 2.956$ vs predicted
   $\log(\sqrt{2\pi\varphi^3}/0.26843) = 2.956$; $\sqrt2$, $q^* = 985$: $3.089$ vs $3.089$;
   $e$, $q^* = 1001$: $2.950$ vs $2.949$.

So the **sharp local law** holds in the strong form: for irrational $\alpha$ of bounded type
$$C(\alpha) - C(\alpha - \varepsilon) \;=\; J(r_-^*)\,(1 + O(\mu^{cq}))
\;=\; \frac{C(\alpha)\,\mu(\alpha)^{q}}{\sqrt{2\pi\alpha(\alpha+1)}\;q^{3/2}}\,\bigl(1 + O(1/q)\bigr),
\qquad q = q_-(\alpha,\varepsilon),$$
and the same on the right with $q_+$; for general irrational $\alpha$ the weak form
$\log(1/D_\mp) = q_\mp\log(1/\mu(\alpha)) + O(\log q_\mp)$ (the tail of same-side
semiconvergents under a huge partial quotient can contribute a bounded factor).

**H2 ✅.** $q_-(\varphi,\varepsilon) \in \{5, 13, 34, 89, 233, 610, 1597\}$ on the grid — all
Fibonacci; $q_-\sqrt\varepsilon \in [0.731, 1.747]$, ratio $2.39$ against the exact sawtooth
ratio $\varphi^2 = 2.618$ (the grid step $10^{1/4}$ misses the corners; the staircase
$q_- = F_k$ on $[\delta_k, \delta_{k-2})$ is exact number theory). Hence
$\log(1/D_\mp)\sqrt\varepsilon$ is log-periodic in $\log\varepsilon$ with period
$4\log\varphi$, as predicted.

**H3 🔬 consistent, weak in range.** Local exponent $\log q_-/\log(1/\varepsilon)$: $e$ spans
$0.38$–$0.64$ against $0.45$–$0.57$ for $\varphi$ and $\sqrt2$; the dips ($0.376$, $0.382$)
sit at the coarse scales of $a_k = 4, 6$; below $10^{-4}$ the partial quotients of $e$ grow
too slowly (linearly) to pull the exponent far from $1/2$. Not falsified; the effect is real
but needs a number with a genuinely large partial quotient to be dramatic.

### What this is, and is not

- **Is:** a two-sided, constant-sharp description of $C$ near every irrational, with the whole
  $\alpha$-dependence in the arithmetic function $q_\mp(\alpha,\cdot)$ (best one-sided
  approximations). It upgrades the paper's Theorem [Continuity at irrationals] from a bound to
  an asymptotic equality, and it makes the Diophantine dependence explicit: the local
  stretched exponent $\liminf_{\varepsilon\to0}\log\log(1/D_\mp)/\log(1/\varepsilon)$ equals
  $1/\omega_\mp(\alpha)$, the reciprocal of the one-sided irrationality exponent ($=1/2$ for
  bounded type and for almost every $\alpha$; $0$ at Liouville numbers, where $C$ is
  continuous with no stretched-exponential modulus at all).
- **Is not:** a defining equation. It is a corollary of the jump theorem plus Farey
  structure; its proof is a page. Value: modest, honest, and it answers the part of open
  question 1 that the channel check left alive.

### Proposed paper addition (not applied — Jan's call)

After Theorem [Continuity at irrationals], a Corollary [Sharp local law at irrationals] with
the strong form for bounded type, the weak form in general, the $\varphi$ log-periodicity as a
remark, and the irrationality-exponent statement; cite this session's numerics
(residual matched to $10^{-3}$ at $\varphi, \sqrt2, e$).

### `02_refined_constant.wl` — the constant, at $\varepsilon = 10^{-6}$ and $10^{-7}$

| $\alpha$ | side | $q^*$ | $\log(1/D) - q^*\log(1/\mu) - \tfrac32\log q^*$ | predicted $\log(\sqrt{2\pi\alpha(\alpha+1)}/C(\alpha))$ | difference |
|---|---|---|---|---|---|
| $\varphi$ | $-$ | 1597 / 4181 | 2.955913 / 2.955910 | 2.955908 | $5\cdot10^{-6}$ / $2\cdot10^{-6}$ |
| $\varphi$ | $+$ | 987 / 2584 | 2.956108 / 2.955984 | 2.955908 | $2\cdot10^{-4}$ / $8\cdot10^{-5}$ |
| $\sqrt2$ | $-$ | 985 / 3363 | 3.089487 / 3.089433 | 3.089434 | $5\cdot10^{-5}$ / $-1\cdot10^{-6}$ |
| $\sqrt2$ | $+$ | 1393 / 2378 | 3.089592 / 3.089503 | 3.089434 | $2\cdot10^{-4}$ / $7\cdot10^{-5}$ |
| $e$ | $-$ | 1001 / 9545 | 2.949371 / 2.949311 | 2.949321 | $5\cdot10^{-5}$ / $-1\cdot10^{-5}$ |
| $e$ | $+$ | 1537 / 5541 | 2.949696 / 2.949485 | 2.949321 | $4\cdot10^{-4}$ / $2\cdot10^{-4}$ |

The differences shrink with $q^*$ like the $O(1/q)$ of Theorem [Exact jump]. The strong form of
the local law holds with its constant, on both sides, at three slopes of different arithmetic
type (bounded partial quotients $1$; bounded $2$; unbounded).

*(Script lesson: `O(1/q*)` inside a Wolfram comment ends the comment at `*)`; the first run
died on that.)*

## 3. Round 2 — pre-registered (Jan: "souhlasím s postupem, pokračuj")

**Paper (done first, editorial):** Corollary [Sharp local law at irrationals] `cor:locallaw`
with proof (upper bound via Farey gaps $\le 1/Q$ so $q\varepsilon \le 1+\varepsilon$; lower
bound via the jump at $r^*$; bounded type via Farey neighbours) and Remark [What the
arithmetic of the slope controls], after Theorem [Continuity at irrationals]; one sentence in
open question 1 recording why the substitution symmetry gives no defining equation.

**H4 (Liouville-type slope) 🤔** — `scripts/03_liouville.wl`. Take
$\alpha_L = [1; 2, 4, 81, 534361, 534361^2\!\cdot\!\ldots]$ with $a_{k+1} = q_k^2$
($q_1 = 2$, $q_2 = 9$, $q_3 = 731$, $q_4 = 390617900$), irrationality exponent
$\omega = 2 + \limsup\log a_{k+1}/\log q_k = 4$. Convergents alternate: $p_2/q_2 = 13/9 < \alpha_L
< p_3/q_3$. Predictions, written before running:
- (a) $q_+(\varepsilon) = 731$ for all $\varepsilon \in (\delta_3, 1/q_3^2) \approx (3.5\cdot
  10^{-12}, 1.9\cdot10^{-6})$, and the semiconvergent staircase $2 + 9j$ above that;
  $q_-(\varepsilon) = 9$ for $\varepsilon > |\alpha_L - 13/9| \approx 1.5\cdot10^{-4}$ and
  $q_-(\varepsilon) = 740$ (the mediant $13/9 \oplus p_3/q_3$) on the whole range
  $(3.5\cdot10^{-12}, 1.5\cdot10^{-4})$: **eight decades of $\varepsilon$ on one plateau.**
- (b) Consequently $C(\alpha_L) - C(\alpha_L - \varepsilon)$ is *constant* on that range, equal
  to the jump at the mediant, of size $\approx \mu(\alpha_L)^{740}$ with $\mu(1.444) \approx
  0.96$, i.e. $\sim 10^{-13}$; the local exponent $\log q_-/\log(1/\varepsilon)$ falls from
  $\approx 0.7$ at $\varepsilon = 10^{-4}$ to $\approx 0.25$ at $10^{-11.5}$ — the predicted
  $1/\omega = 1/4$ — on both sides.
- (c) The strong form of the law still holds here (the next denominators differ by $\ge 731$),
  residual constant within $10^{-2}$ of $\log(\sqrt{2\pi\alpha(\alpha+1)}/C(\alpha_L))$.
- *Falsified by:* a plateau shorter than predicted, an exponent that stays above $0.4$, or a
  residual off by more than $0.1$.

**Gate-check of the speculative successor (factorisation $C = $ analytic $\times$ arithmetic)
— KILLED before compute.** The candidate is $C = U\cdot(C/U)$ with $U = 1 - \rho_0$ the
floor-free series (Proposition [floor-free]). Then, exactly,
$$\log\frac{C(\alpha)}{U(\alpha)} = -\sum_{n\ge1}\frac{I_{1/2}(n, \alpha n + 1) - I_{1/2}(n,
\lfloor\alpha n\rfloor + 1)}{n},$$
a sum over $n$ of the *fractional part* $\{\alpha n\}$ smoothed by the local column density
$P(S_n \approx \alpha n) \asymp \mu^n/\sqrt n$. So the "arithmetic part" is a Sturmian sum
$\sum_n f(\{n\alpha\})\,g(n)$ with exponentially decaying weights — dominated by the first
$O(1/\log(1/\mu))$ columns, where no self-similarity acts; Ostrowski/Dedekind-sum machinery
needs polynomial or $1/n$ weights over long ranges. Channel mismatch of the same kind as
direction 1, and the identity itself is just Proposition [floor-free] minus Theorem [Sparre
Andersen]. Not pursued; the identity is worth one sentence at most. (The only regime where
long Sturmian ranges matter is $\alpha \to 1^+$, $\mu \to 1$ — the phase transition, already
a separate open item.)

## 4. Round 2 results — `03_liouville.wl` / `03_output.txt`

$\alpha_L = 1.44459644\ldots$, $C(\alpha_L) = 0.218865971685$, $\mu = 0.96016$,
$\log(1/\mu) = 0.040655$, predicted residual constant $3.06909$. Convergents: $13/9$ below at
distance $1.52\cdot10^{-4}$, $1056/731$ above at $3.50\cdot10^{-12}$.

**H4(a) ❌ in the details — I had the two sides and the semiconvergent distances wrong.**
Between two same-side convergents the semiconvergents $s_j = (p_{k-1}+jp_k)/(q_{k-1}+jq_k)$ are
consecutive Farey neighbours, so $|\alpha - s_j| \approx q_k^{-2}(1/j - 1/a_{k+1})$, not
"$\approx 1/(q'_j q_{k+1})$". Hence:
- **right side** ($p_3/q_3$ side): staircase $q_+ = 2 + 9j$ for $\varepsilon$ from $10^{-1}$
  down to $1.9\cdot10^{-6}$ (distance of $s_{80}$, denominator 722), then the plateau
  $q_+ = 731$ from $1.9\cdot10^{-6}$ down to $\delta_3 = 3.5\cdot10^{-12}$ — **5.7 decades**, on
  which $\log(1/D_+) = 42.6796931838034$ is constant to all 16 digits shown;
- **left side**: $q_- = 9$ down to $1.5\cdot10^{-4}$, then $740$ (the mediant $1069/740$, at
  distance $1.85\cdot10^{-6}$) for two decades, then the semiconvergent staircase
  $q_- = 9 + 731j \approx 1/(731\,\varepsilon)$: $1471, 4395, 13898, \ldots, 1.32\cdot10^{7}$ at
  $\varepsilon = 10^{-10}$.

**H4(b) ✅ on the right, and a surprise on the left.** Local exponent $\log q_+/\log(1/\varepsilon)$
falls monotonically along the plateau: $0.477$ ($10^{-6}$), $0.409$ ($10^{-7}$), $0.358$
($10^{-8}$), $0.318$ ($10^{-9}$), $0.286$ ($10^{-10}$), heading to $\log 731/\log(1/\delta_3)
= 0.250 = 1/\omega$ at the end of the plateau. On the left the exponent **rises** —
$0.52, 0.56, 0.59, 0.62, 0.64, 0.66, 0.68, 0.71$ — towards $1$: with a huge partial
quotient the far side is *smoother than generic* ($q_- \asymp 1/\varepsilon$ instead of
$\varepsilon^{-1/2}$) at exactly the scales where the near side is as rough as the
irrationality exponent allows. One-sided Diophantine structure, one-sided regularity: the
corollary's $q_\mp$ is the right object, and "the" local exponent of $C$ at $\alpha$ is not
one number.

**H4(c) ✅ where the Farey gap is large, and the bounded-factor caveat is real and
quantitative.** Residual minus $\tfrac32\log q$: on the right plateau $3.06924$, on the left
staircase $3.06900, 3.06893, 3.06887, 3.06886, \ldots$ against predicted $3.06909$ (agreement
$10^{-4}$, improving with $q$). But on the ranges where the interval contains a *family with
denominator gap $q_2 = 9$* — left $\varepsilon \in [10^{-5}, 10^{-4}]$ with $q_- = 740$, right
staircase $2 + 9j$ — the residual sits at $1.92$–$2.31$: the increment is $J(r^*)\sum_m
\mu^{9m} \approx J(r^*)/(1-\mu^9) = 3.27\,J(r^*)$, observed $e^{3.069 - 1.925} = 3.14$ (the
family is only partly inside the interval). This is precisely the mechanism excluded by the
bounded-type hypothesis in Corollary [Sharp local law], now seen with its predicted size.

**Status of H4:** weak law ✅ everywhere; strong law ✅ where Farey gaps are $\ge 731$, ❌ by
the predicted bounded factor where they are $9$; exponent $\to 1/4$ ✅ on the near side; the
rising exponent on the far side was not predicted. Script note: the grid was cut at
$10^{-10}$ after the first run stalled at $10^{-10.5}$ ($q_- \approx 4\cdot10^{7}$).

## 5. Audit of the paper's open questions (Jan: "jsou všechny aktuální? i 6. Spectral geometry?")

Checked all seven. 1–4, 7 current. **5 (OEIS):** re-queried today, `1,3,10,34,121,441,1628`
and `1,3,10,35,125,456,1688` still return "No results" — current. **6 (Spectral geometry):
stale on two counts**, checked in `scripts/04_spectral_geometry_check.wl` / `04_output.txt`:
- "For $q = 1$ all roots are real" is false as written: the master polynomial has
  $2, 2, 4, 4$ non-real roots (outside the unit disk) for $k = 3, 4, 5, 6$; only the interior
  root is real.
- The "patterns" are exact and fully described: every root satisfies $|2t-1| = |t|^{1+p/q}$
  (checked to 38 digits at 8 slopes); the sub-unit ones sit on the single inner loop of that
  curve inside $|t - \tfrac12| < \tfrac12$, crossing the real axis at $\rho_0$ and at
  $r_1 < \tfrac12$ (a root iff $q$ even); they are the $q$ points where
  $\psi = q\arg(2t-1) - (p+q)\arg t \in 2\pi\mathbb Z$, equally spaced in $\psi$ because the loop
  winds once around $\tfrac12$ and not around $0$; along convergents they fill the loop of
  $\Gamma_\alpha$ with density $\tfrac{1}{2\pi}|d(\arg(2t-1) - (1+\alpha)\arg t)|$ (the
  discrepancy in $\arg(2t-1)$ alone decreases $0.21 \to 0.08$ but $q\cdot$disc grows, so the
  uniform variable is $\psi$, not the angle). Real parts of the sub-unit roots along
  $\varphi$-convergents span $[0.441, 0.688]$, not "near $1/2$".
- The narrowed successor ("strong Szegő asymptotics whose constant is $\log C(\alpha)$") was
  gate-checked before writing, per Jan's condition: its constant term *is* $\log C(\alpha)$
  with only $O(\mu^{cq})$ corrections, so it restates open question 1; and Szegő-type formulas
  are analytic in the symbol, which $C|_{\text{irrationals}}$ cannot be. Not solvable, not a
  good question — dropped.

**Applied:** item 6 removed from the open questions; its exact content is now Remark [Geometry
of the roots] `rem:rootgeometry` after Proposition [$q$ roots] in §6 (with the sentence that
the limit carries no information about $C(\alpha)$); open question 1 gained the reason
(no functional of a continuously varying limit can represent $C$ on the irrationals). Paper
43 pp, compiles clean; open questions now 1–6.

## 6. Jan's observation: the minimal-polynomial coefficients look predictable — `05_minpoly_closed_form.wl`

Jan's quantity (coefficient of $x^{k-2}$ in the minimal polynomial of $C(k)$, $k = 3..16$) is
$6, 10, 15, \ldots, 136 = \binom{k+1}{2}$, differences $4, \ldots, 16$. Closed forms, all checked:
- **K1 ✅ integer slopes** ($k = 2..16$): $m_k(x) = (-1)^{k+1}[(1-x)^{k+1} + 2x - 1]/x$, the
  alternating Pascal row $k+1$ with constant term $(-1)^k(k-1)$; trivial from $C(k) = 1 - \rho_k$.
- **K2 ✅ every slope:** the minimal polynomial of $C(p/q)$ is the characteristic polynomial of
  the $q$-th compound (exterior power) of the companion matrix of $\widetilde N(z) = \pm N(1-z)$,
  exactly at $3/2, 4/3, 7/3, 5/3$ (sign only at odd degree); at $5/2$ the compound polynomial
  is minpoly $\times$ two cubics (the reducible case, as it must be).
- **K3 ✅** the $3/2$ coefficients are the classical second-compound formulas
  $e_1(\Lambda^2) = e_2$, $e_2(\Lambda^2) = e_1e_3 - e_4$, $e_3(\Lambda^2) = e_3^2 + e_1^2e_4 - 2e_2e_4$
  with $e = (5, 10, 8, 1)$: $10, 39, 69$.
- **K4 ✅ (post hoc)** $e_m(u) = \binom{p+q}{m} - 2\binom{q}{p+q-m}$ (hockey stick on
  $N(1-z)$), so for fixed $q$ and $j$ the coefficient of $x^{\deg - j}$ is a polynomial in $p$
  of degree $qj$ once $p > qj$; $q = 2$, $j = 2$: $(p+2)\binom{p+2}{3} - \binom{p+2}{4}$ gives
  $630, 1485, 3003$ at $p = 7, 9, 11$ (and not at $5/2$, where the minpoly is a proper factor).
Use: exact minimal polynomials without root-finding, invariants (trace $= e_q(u) =
[x^{p-1}]N(1+x)$, second coefficient, norm), and one sentence that explains every coefficient
pattern. Not new mathematics (compound matrices are classical); proposed as a remark in the
paper's Example [Degrees and norms] — Jan's call.

## 7. Paclet: `BeattyBarrierPolynomial` and the fast exact route (Jan's request)

Jan asked for the remark in the paper (done, Remark [The polynomial in closed form]), for a
symbolic variant to study in Wolfram, and for `WorkingPrecision -> Infinity` at high degree
"if the speed gain is real". Benchmarks first, `scripts/06`–`08`:

| degree (slope) | compound polynomial | `FactorList` | `RootIntervals` + verify | **canonical total** | `RootReduce` of the product (old) |
|---|---|---|---|---|---|
| 66 (11/2) | 0.01 s | 0.01 s | 0.3 s | 0.3 s | 0.3 s |
| 153 (17/2) | 0.05 s | 0.03 s | ~0.2 s | 0.3 s | 2.3 s |
| 210 (7/4) | 0.09 s | 0.08 s | 0.27 s | **0.48 s** | 59 s |
| 252 (6/5) | 0.1 s | 0.09 s | 0.36 s | ~0.6 s | > 300 s (old limit) |
| 462 (7/5) | ~0.6 s | 0.52 s | 1.5 s | ~2.6 s | — |
| 924 (7/6) | 3.5 s | 0.77 s | 4.9 s | **9.0 s** | — (compound via `Minors`, 2026-09-21: ~40 min) |

Dead ends recorded: `CountRoots` for the index (38 s at 210, 282 s at 924 even on a
$10^{-30}$ window); `Root[{f, x0}]` does not numericize for these polynomials.

**Implemented** (`Orbit/Kernel/BeattyBarrier.wl`):
- `BeattyBarrierPolynomial[p/q, x]`: the conjugate polynomial by exact power sums
  ($e_m(1-y) = \binom{p+q}{m} - 2\binom{q}{p+q-m}$, Newton twice); degree 924 in 3.5 s.
- `BeattyBarrierPolynomial[k, x]` (symbolic $k$): $(-1)^{k+1}[(1-x)^{k+1} + 2x - 1]/x$.
- `BeattyBarrierPolynomial[{p, q}, x, j]` (symbolic $p$, integer $q$): the $j$ leading terms
  with coefficients as factored polynomials in $p$, valid for $p > qj$; e.g. $q = 2$, $j = 2$
  gives $x^D - \binom{p+2}{2}x^{D-1} + \tfrac{p(p+1)(p+2)(p+3)}{8}x^{D-2}$, $D = \binom{p+1}{2}$.
- `BeattyBarrierConstant[..., WorkingPrecision -> Infinity]` now returns the canonical
  `Root[m, k]` at every degree: conjugate polynomial → `FactorList` → factor vanishing at a
  60-digit approximation → `RootIntervals` for the index → verified by `N[Root[m,k], 60]`
  (message `::rootindex` and `$Failed` if the check fails). `"Reduce" -> False` still gives the
  product over exact kernel roots; the old degree limit 120 and message `::unreduced` are gone.
- Tests: 7 for the polynomial (sextic at 3/2, quadratic at 2, annihilation of the exact $C(4/3)$,
  invariants at 7/3, factor degrees $\{3,3,9\}$ at 5/2, symbolic $k$, symbolic $p$ against 9/2,
  degree 924), 3 for the exact route (canonical at 6/5 and 7/5, equality with `RootReduce` at 5/3).

## 8. Jan's toy experiment: "the integral has denominator 420 iff y is prime" — `09_integral_denominator_wheel.wl`

Jan integrated the product of the two cubics of the $5/2$ slope,
$f = (x^3-5x^2+4x-1)(x^3-4x^2+9x-9) = x^6 - 9x^5 + 33x^4 - 71x^3 + 85x^2 - 45x + 9$,
and observed $\mathrm{Denominator}\bigl[\int_0^y f\bigr] = 420$ apparently exactly at primes
$y \in [3, 100]$. **It is an artefact, and the mechanism is complete.**

$420 = \mathrm{lcm}(1, \ldots, 7)$, so $\mathcal N(y) := 420\int_0^y f \in \mathbb Z[y]$ and the
denominator is $420/\gcd(420, \mathcal N(y))$: it equals $420$ iff $\gcd(\mathcal N(y), 420) = 1$.
For each prime $r \mid 420$ only the term with $r \mid j+1$ survives the reduction (all other
$420/(j+1)$ are divisible by $r$), and Fermat collapses it to a linear function of $y$:

| $r$ | surviving term | $\mathcal N(y) \bmod r$ | condition |
|---|---|---|---|
| 7 | $60\,a_6y^7$, $a_6 = 1$ (monic) | $4y$ | $7 \nmid y$ |
| 5 | $84\,a_4y^5$, $a_4 = 33$ | $2y$ | $5 \nmid y$ |
| 3 | $140\,a_2y^3 + 70\,a_5y^6$, $a_5 = -9 \equiv 0$, $a_2 = 85 \equiv 1$ | $2y$ | $3 \nmid y$ |
| 2 | $105\,a_3y^4$, $a_3 = -71$ odd | $y$ | $2 \nmid y$ |

So **denominator $= 420 \iff \gcd(y, 210) = 1$** — verified identically on $1..250$. It is Euler's
wheel of $210$, i.e. trial division by $2, 3, 5, 7$, in disguise. Consequences:
- it **fails at the primes $3, 5, 7$** themselves (denominators $140, 84, 60$);
- it **fails at every composite coprime to $210$**: $121, 143, 169, 187, 209, 221, 247, \ldots$
  The smallest is $11^2 = 121$, just above the plotted range $3..100$ — that is why the picture
  looked clean.
- **Nothing depends on the $5/2$ cubics.** Control: $502$ of $3000$ random monic degree-6 integer
  polynomials give exactly the same wheel ($16.7\%$ against the predicted
  $\tfrac12\cdot\tfrac45\cdot\tfrac49 = 17.8\%$: $a_3$ odd, $5 \nmid a_4$, and $(a_2, a_5)$ mod 3
  avoiding both nonzero classes of $y$).
- The degree-9 factor Jan had commented out behaves differently and not at all prime-like: since
  $7 \mid a_6 = -252$ the top term dies mod 7, the full denominator $\mathrm{lcm}(1..10) = 2520$
  **never occurs**, and only $\{1, 3, 5, 8, 15, 24, 40, 120\}$ appear.

**Why no wheel of this kind can do better:** the primes involved are those $\le \deg f + 1$, so the
test is trial division by primes up to $\deg f + 1$ and first fails at $(\text{largest such
prime})^2$. Detecting primes up to $N$ needs $\deg f \approx \sqrt N$ — the cost of trial division,
re-encoded. Recorded as a closed negative.

## 9. Correction: the exponential weights were the wrong reason — `10_mellin_arithmetic_factor.wl`, `11_sawtooth_closed_form_probe.wl`

Jan objected to the morning gate-check of the factorisation $C = U\cdot(C/U)$: *"Proč je
exponenciální pokles vah problém? Nelze například pracovat v logaritmických souřadnicích?"*
**He is right, and the morning sentence was wrong as stated.** Exponential decay is not an
obstruction; in Mellin coordinates it is a harmless kernel.

**What the argument should have said (M2).** The obstruction is *scale non-invariance*, not
decay. The Ostrowski renormalisation rescales the column index, $n \to \alpha n$, and under it
$\mu^n \mapsto (\mu^{\alpha})^n$: the weight family is covariant but has no fixed point, since
$\mu \mapsto \mu^{\varphi}$ fixes nothing in $(0,1)$ ($0.9290 \mapsto 0.8877$). The weights
invariant under $n \mapsto cn$ are exactly the pure powers $n^{-s}$.

**Jan's fix is the right one and it works (M3).** Pure powers are the eigenfunctions of scaling,
so decomposing the exponential into them is precisely the Mellin transform:
$$\sum_n \{n\alpha\}\,n^{-\beta}\mu^n \;=\; \frac{1}{2\pi i}\int_{(c)}\Gamma(s)\,\lambda^{-s}\,
D(\beta+s,\alpha)\,ds, \qquad \lambda = \log\tfrac1\mu, \quad D(s,\alpha) = \sum_n \{n\alpha\}n^{-s}.$$
Checked at $\alpha = \varphi$: direct sum $0.945735848591814714$, contour integral
$0.945735848591814725$, relative difference $1.2\cdot10^{-17}$. The exponential rate enters only
through the analytic kernel $\Gamma(s)\lambda(\alpha)^{-s}$, and all arithmetic sits in
$D(s,\alpha) = \tfrac12\zeta(s) + \Psi(s,\alpha)$, whose first half is analytic in $\alpha$ (a
polylogarithm in $\mu$) and whose sawtooth half $\Psi(s,\alpha) = \sum_n ((n\alpha))n^{-s}$ is a
classical object with a Gauss-map renormalisation.

Supporting checks: the exact identity $\log(C/U) = -\sum_n T_n$ reproduces $\log(C/U) =
-0.152275154830935412$ to 39 digits at $\varphi$ (M1), and the first-order sawtooth model
$-\sum_n \frac{\{n\alpha\}}{n}P(S_n = \lfloor\alpha n\rfloor+1)$ captures $90.8\%$ of it, so the
arithmetic content really is the sawtooth with smooth positive weights $\asymp \mu^n n^{-3/2}$.

**Where the obstruction actually lives (M4), by contrast with Brjuno.** The Brjuno function
satisfies the cocycle $B(x) = -\log x + x\,B(\{1/x\})$ with a **scalar** multiplier, so at a
Gauss-periodic point it collapses to a geometric series and has a closed form: at the fixed point
$x = 1/\varphi$, $B = \varphi^2\log\varphi = 1.2598289137940\ldots$ (verified to 12 digits
against 60 levels of the direct sum). Our $\Psi(s,\alpha)$ renormalises with an **operator**
multiplier, the transfer operator of the Gauss map (Wilton's function; Lewis–Zagier period
functions; Bettin–Conrey for $E_2$): at a fixed point the relation determines a *function* up to
growth conditions, not a number, and evaluating it at one point is an operator problem of the
Gauss–Kuzmin–Wirsing type. **That is the real reason a defining equation does not drop out, and
it is a much better reason than the one recorded this morning.**

**Adversarial probe for a hidden closed form (script 11), negative.** Integer-relation search at
$\varphi$ over $\{1, \zeta(s), \log\varphi, \sqrt5, \pi^2, \log 2\}$, height cap $10^6$, on the
$\sim12$ trustworthy digits: the vectors returned for $\Psi(2,\varphi)$, $\Psi(3,\varphi)$ and
$\log(C/U)$ have heights $452$, $9300$, $88$, i.e. exactly the pigeonhole scale $10^{12/5}$ for
that many digits and basis elements, whereas a planted algebraic control
$\log((3-\sqrt5)/2)/4 = -\tfrac12\log\varphi$ is recovered at height $2$. No closed form.

**Status change.** The factorisation direction is no longer "killed because the weights decay";
it is **reformulated**: the arithmetic factor of $C(\alpha)$ is a Wilton-class cocycle over the
Gauss map, exactly computable, with no closed form at a point for a structural reason that is
known in the literature. Proposed one-sentence addition to the paper's open question 1 — Jan's
call, not applied.
