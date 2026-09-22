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

## 2. Results

*(empty at pre-registration)*
