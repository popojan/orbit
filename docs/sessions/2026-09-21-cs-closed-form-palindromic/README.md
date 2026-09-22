# Closed form for the conjugates $C_S$, and a proof of "palindromic $\iff p = q+1$" (one direction)

**Date:** 2026-09-21
**Origin:** follow-up to `2026-09-09-c-alpha-map-outside-view`, whose H5 left the mechanism guess
$C_S = (\text{unit}) \cdot \prod_{i \in S}(1 - t_i)$ **untested**, and the refined conjecture
"minimal polynomial of $C(p/q)$ palindromic $\iff p = q+1$" at 🔬 11/11 with no proof.

**Task:** elaborate the refined successor conjecture and try to prove the identity that the
2026-09-21 morning numerics reduced it to, namely $u_S \cdot u_{S^c} = 1$.

---

## 0. Provenance and honest ordering

This session has an unusual history that the Hypothesis-First protocol requires me to record.

1. **2026-09-21 morning (before this folder existed).** On a cross-session request I ran two
   numerical checks: (a) the H5 mechanism guess — confirmed, $C_S/\prod_{i\in S}(1-t_i)$ is an
   algebraic unit orbit-by-orbit at $3/2, 5/2, 4/3$; (b) a hypothesis I pre-registered in the
   script header of `03_complement_involution.wl` before running it — $p = q+1 \iff n = 2q \iff$
   subset complementation is a size-preserving involution, whence $C_S \cdot C_{S^c} = 1$ —
   confirmed to $\sim$297 digits at $3/2, 4/3, 5/4$.
   Those runs reduced the conjecture to the single unproven identity $u_S \cdot u_{S^c} = 1$.
2. **This session.** Jan asked for the identity to be proved. Working the algebra produced a
   closed form for $C_S$ that is *stronger* than the identity and proves it outright. The
   hypotheses in §2 were written down before `04_closed_form_check.wl` was run.

So: §1 numerics predate the write-up (but restate a guess already recorded in committed
`STATUS.md`); §3 is a derivation, not a fit; §2 hypotheses were pre-registered against §4.

---

## 1. Setup and notation

Fix coprime $p > q \geq 1$, $\alpha = p/q$. The session of 2026-09-09 builds the conjugates of
$C(\alpha)$ from the **master polynomial**

$$M(t) \;=\; \frac{t^{p+q} - (2t-1)^q}{t-1}, \qquad \deg M = n := p+q-1,$$

via `cFromRoots[S, p, q]` (`scripts/04_conjugate_product.wl` of that session): for a $q$-subset
$S$ of the master roots one solves a $q \times q$ boundary system and reads off
$C_S = (1 - \rho_S)/2$. The minimal polynomial of $C(p/q)$ is the factor of
$\prod_S (x - C_S)$ vanishing at the true value.

**The $y$-coordinate.** Substituting $t = y^q$ turns the master equation into the
Banderier–Flajolet kernel equation, because $2t - 1 = 2y^q - 1 = y^{p+q}$:

$$N(y) \;=\; \frac{y^{p+q} - 2y^q + 1}{y - 1}, \qquad \deg N = n, \qquad t_i = y_i^{\,q}.$$

Two evaluations used throughout, both by L'Hôpital on the numerator at $y = 1$ resp. $t = 1$:

$$\prod_{i=1}^{n} (1 - y_i) \;=\; N(1) \;=\; p - q, \qquad
  \prod_{i=1}^{n} (1 - t_i) \;=\; M(1) \;=\; p - q .$$

Write $\Pi_S(y) := \prod_{i \in S}(y - y_i)$, so $N = \Pi_S \cdot \Pi_{S^c}$ for every subset,
and $\Pi_S(1) = \prod_{i \in S}(1 - y_i)$.

---

## 2. Pre-registered hypotheses

| # | statement | status |
|---|---|---|
| **A1** | In the $y$-coordinate the boundary system is a Vandermonde system; explicitly $v_i(j) = y_i^{m_j - q}$ with $m_j = pj \bmod q$, and $m_j$ runs over all residues as $j = 0..q-1$ | ✅ PROVEN + 🔬 10/10 |
| **A2** | $\rho_S = R_S(1)$, the value at $y=1$ of the degree-$\le q-1$ interpolant of $y \mapsto y^{p+q}$ at the nodes $\{y_i\}_{i \in S}$ | ✅ PROVEN |
| **A3** | $Q_S(1) = 2$ for **every** $p, q$ and every $q$-subset $S$, where $y^{p+q} = Q_S \Pi_S + R_S$ | ✅ PROVEN + machine-checked symbolically 10/10 |
| **A4** | **$C_S = \prod_{i \in S}(1 - y_i) = \Pi_S(1)$ exactly** — no unit factor, no linear solve | ✅ PROVEN + 🔬 10 slopes, 515 subsets, 245+ digits |
| **A5** | $\prod_{\text{all } S} C_S = (p-q)^{\binom{n-1}{q-1}}$, and $\binom{n}{q}\frac{q}{n} = \binom{n-1}{q-1}$ reproduces the empirical exponent $e = dq/n$ | ✅ PROVEN (with a caveat: orbit-wise it is **false**, see §3.4) |
| **A6** | $u_S \cdot u_{S^c} = 1$ (the identity Jan asked about) follows as $M(1)/N(1) = 1$ | ✅ PROVEN |
| **A7** | $p = q+1 \Rightarrow$ minimal polynomial of $C(p/q)$ is palindromic — **proven**, not just verified | ✅ PROVEN + exact at $2, 3/2, 4/3$ |

**What would falsify A4:** any $q$-subset at any tested slope where $C_S \neq \Pi_S(1)$ beyond
round-off. This is the load-bearing claim; A5–A7 are corollaries of it.

---

## 3. Derivation

### 3.1 The boundary system is a Vandermonde system (A1)

From `ampl`, the amplitude after $j$ periods of the rise sequence
$\mathrm{rs}_m = \lfloor p(m+1)/q \rfloor - \lfloor pm/q \rfloor$ telescopes, since
$\sum_{m<j} \mathrm{rs}_m = \lfloor pj/q \rfloor$:

$$A_i(j) \;=\; \prod_{m=0}^{j-1} \frac{2t_i - 1}{t_i^{\,\mathrm{rs}_m + 1}}
  \;=\; \frac{(2t_i-1)^j}{t_i^{\,j + \lfloor pj/q \rfloor}} .$$

In the $y$-coordinate $2t_i - 1 = y_i^{p+q}$ and $t_i = y_i^q$, so the matrix entry
$v_i(j) = A_i(j)/t_i$ becomes

$$v_i(j) \;=\; y_i^{(p+q)j - q(j + \lfloor pj/q\rfloor + 1)} \;=\; y_i^{\,m_j - q},
  \qquad m_j := pj - q\lfloor pj/q \rfloor = pj \bmod q .$$

Because $\gcd(p,q) = 1$, $j \mapsto m_j$ is a bijection of $\{0,\dots,q-1\}$: **the boundary
matrix is a Vandermonde matrix in the $y_i$, up to a row permutation and the column scaling
$y_i^{-q}$.** The Sturmian rise pattern, which is what makes the system look complicated in
$t$, is exactly the permutation and disappears.

Note also $A_i(q) = (2t_i-1)^q/t_i^{q+p} = 1$: the kernel equation *is* the statement that the
amplitude has period $q$.

### 3.2 The solution is Lagrange interpolation (A2)

Put $b_i := c_i y_i^{-q}$. The system $\sum_{i \in S} c_i v_i(j) = 1$ for $j = 0..q-1$ becomes,
after the permutation,

$$\sum_{i \in S} b_i \, y_i^{\,k} \;=\; 1 \qquad (k = 0, 1, \dots, q-1).$$

Let $L_i$ be the Lagrange basis for the nodes $\{y_i\}_{i \in S}$. Interpolating $h(y) = y^k$
exactly ($\deg h \le q-1$) and evaluating at $y = 1$ gives $\sum_i y_i^k L_i(1) = 1$ for each
$k \le q-1$, so by uniqueness $b_i = L_i(1)$.

The read-out weight is $w_i = A_i(j_0)\,t_i^{s_0}$ with $s_0 = \lfloor p/q \rfloor$ and
$j_0 = 1 \bmod q$; in both cases $q \ge 2$ and $q = 1$ this collapses to $w_i = y_i^{\,p}$.
Hence $c_i w_i = b_i y_i^{q} \cdot y_i^{p} $ and

$$\rho_S \;=\; \sum_{i \in S} L_i(1)\, y_i^{\,p+q} \;=\; R_S(1),$$

the interpolant of $y \mapsto y^{p+q}$ at the nodes of $S$, evaluated at $1$. **The ruin
read-out is an interpolation residue.**

### 3.3 The quotient at $1$ is always $2$ (A3)

Divide with remainder, $y^{p+q} = Q_S(y)\Pi_S(y) + R_S(y)$, $\deg R_S \le q-1$. Setting $y=1$,

$$1 \;=\; Q_S(1)\,\Pi_S(1) + \rho_S \qquad\Longrightarrow\qquad
  C_S = \frac{1 - \rho_S}{2} = \frac{Q_S(1)\,\Pi_S(1)}{2}.$$

Now compute $Q_S$ in closed form. The defining identity of $N$ is
$y^{p+q} = (y-1)N(y) + 2y^q - 1$, and $N = \Pi_S \Pi_{S^c}$, so

$$y^{p+q} \;=\; \Pi_S(y)\,\bigl[(y-1)\Pi_{S^c}(y)\bigr] \;+\; \bigl(2y^q - 1\bigr).$$

The bracket has degree $p$, which is right for $Q_S$, but the trailing term has degree exactly
$q$, one too many for a remainder. Since $\Pi_S$ is monic of degree $q$, reduce once:
$2y^q - 1 = 2\Pi_S(y) - \bigl[2(\Pi_S(y) - y^q) + 1\bigr]$, where $\Pi_S - y^q$ has degree
$\le q-1$. Therefore

$$\boxed{\,Q_S(y) = (y-1)\,\Pi_{S^c}(y) + 2\,}, \qquad
  R_S(y) = -2\bigl(\Pi_S(y) - y^q\bigr) - 1 .$$

The factor $(y-1)$ kills the $\Pi_{S^c}$ term at $y = 1$ regardless of $p$, $q$ and $S$:

$$Q_S(1) = 2 .$$

### 3.4 Closed form (A4) and its corollaries

$$\boxed{\;C_S \;=\; \prod_{i \in S} (1 - y_i) \;=\; \Pi_S(1)\;}$$

for every $q$-subset $S$, every coprime $p > q \ge 1$. The $q \times q$ linear solve, the
Sturmian rise sequence and the $\rho$ read-out all cancel. In particular $C(p/q)$ itself is
$\prod_{i \in S_0}(1 - y_i)$ over the sub-unit roots $S_0 = \{i : |y_i| < 1\}$.

**A5 — the norm.** Each index lies in $\binom{n-1}{q-1}$ of the $\binom{n}{q}$ subsets, so

$$\prod_{\text{all } S} C_S \;=\; \prod_{i=1}^n (1 - y_i)^{\binom{n-1}{q-1}} \;=\; (p-q)^{\binom{n-1}{q-1}},$$

and $\binom{n}{q}\cdot \frac{q}{n} = \binom{n-1}{q-1}$, which is the empirical exponent
$e = dq/n$ of 2026-09-09 whenever $d = \binom{n}{q}$, i.e. whenever $\prod_S (x - C_S)$ is
irreducible. This also **explains the per-orbit anomaly** found on 2026-09-21: at $5/2$ the
product polynomial is reducible ($3 + 3 + 9$) and the $(p-q)$-mass splits $3^0, 3^2, 3^3$ — the
formula constrains only the total $3^5$, never the individual orbits.

**A6 — the identity Jan asked for.** The measured unit was
$u_S = C_S / \prod_{i\in S}(1-t_i) = \prod_{i \in S} \frac{1-y_i}{1-y_i^q}
     = \prod_{i \in S} \Phi(y_i)^{-1}$, $\Phi(y) = 1 + y + \dots + y^{q-1}$.
When $S^c$ is also a $q$-subset the two index sets partition all $n$ roots, so

$$u_S \cdot u_{S^c} \;=\; \prod_{i=1}^{n} \Phi(y_i)^{-1}
  \;=\; \left(\frac{\prod_i (1 - t_i)}{\prod_i (1 - y_i)}\right)^{-1}
  \;=\; \frac{N(1)}{M(1)} \;=\; \frac{p-q}{p-q} \;=\; 1 . \qquad \blacksquare$$

**A7 — the palindromic direction.** $S^c$ is a $q$-subset $\iff n - q = q \iff p+q-1 = 2q
\iff p = q+1$. In that case complementation is a fixed-point-free involution on the
$\binom{2q}{q}$ conjugate indices and

$$C_S \cdot C_{S^c} \;=\; \Pi_S(1)\,\Pi_{S^c}(1) \;=\; N(1) \;=\; p - q \;=\; 1 .$$

So the multiset $\{C_S\}$ is closed under $x \mapsto 1/x$; hence so is the root multiset of any
Galois-stable factor, and the minimal polynomial of $C(q{+}1/q)$ is self-reciprocal
(palindromic up to sign). $\blacksquare$

**Status of the converse.** "Palindromic $\Rightarrow p = q+1$" is *not* proven. For
$p - q \ge 2$ there is no complementation pairing at all ($|S^c| = n-q \ne q$), so the argument
gives nothing, and the norm route is blocked by the same per-orbit anomaly: at $5/2$ one orbit
*is* a unit (degree 3, $|{\rm const}| = 1$) even though $p - q = 3$. What remains open is
sharper than before: **is $\prod_{i \in S_0}(1 - y_i)$ over the sub-unit roots a unit only when
$p = q+1$?**

---

## 4. Verification

All hypotheses ✅ **CONFIRMED**. Four independent routes agree.

### 4.1 High precision, ten slopes — `04_closed_form_check.wl` / `04_output.txt`

250-digit roots; every quantity checked against the 2026-09-09 `cFromRoots` boundary solve.

| $\alpha$ | $n$ | $q$ | #subsets | A4 $\max\lvert C_S - \Pi_S(1)\rvert$ | A5 $\prod_S C_S$ | A7 |
|---|---|---|---|---|---|---|
| 2 | 2 | 1 | 2 | 0 (249 d) | 1 | ✅ pairs |
| 3 | 3 | 1 | 3 | 0 (249 d) | 2 | — ($\lvert S^c\rvert = 2$) |
| 3/2 | 4 | 2 | 6 | 0 (247 d) | 1 | ✅ pairs |
| 5/2 | 6 | 2 | 15 | 0 (247 d) | 243 = $3^5$ | — ($\lvert S^c\rvert = 4$) |
| 4/3 | 6 | 3 | 20 | 0 (246 d) | 1 | ✅ pairs |
| 5/3 | 7 | 3 | 35 | 0 (246 d) | 32768 = $2^{15}$ | — |
| 7/2 | 8 | 2 | 28 | 0 (247 d) | 78125 = $5^7$ | — |
| 5/4 | 8 | 4 | 70 | 0 (245 d) | 1 | ✅ pairs |
| 7/3 | 9 | 3 | 84 | 0 (246 d) | $4^{28}$ | — |
| 6/5 | 10 | 5 | 252 | 0 (245 d) | 1 | ✅ pairs |

A1 ($m_j$ a permutation) and A3 ($Q_S(1) = 2$, by explicit `PolynomialQuotient`) hold at every
slope. The predicted $\prod_S C_S = (p-q)^{\binom{n-1}{q-1}}$ matches the observed value in all
ten cases, including the four where the 2026-09-09 exponent $e = dq/n$ was only empirical.

### 4.2 Exact, no floating point — `05_symbolic_proof.wl` / `05_output.txt`

- **Step 1** $(y-1)N = y^{p+q} - 2y^q + 1$: `True` at all ten slopes.
- **Step 2** the division identity with **indeterminate coefficients** for $\Pi_S$ and
  $\Pi_{S^c}$: $\deg R_S \le q-1$ ✅, $Q_S\Pi_S + R_S = (y-1)\Pi_S\Pi_{S^c} + 2y^q - 1$ ✅, and
  $Q_S(1) = 2$ ✅ — at all ten slopes, symbolically. **This is the proof of §3.3, machine-checked.**
- **Step 3** exact minimal polynomials from the closed form via `Root` objects:

| $\alpha$ | minimal polynomial of $C$ | deg | palindromic | $\lvert N(C)\rvert$ | $1/C$ conjugate | $C_S C_{S^c} = 1$ exactly |
|---|---|---|---|---|---|---|
| 2 | $x^2 - 3x + 1$ | 2 | yes | 1 | yes | ✅ 2/2 |
| 3 | $x^3 - 4x^2 + 6x - 2$ | 3 | **no** | 2 | no | n/a |
| 3/2 | $x^6 - 10x^5 + 39x^4 - 69x^3 + 39x^2 - 10x + 1$ | 6 | yes | 1 | yes | ✅ 6/6 |
| 5/2 | $x^9 - 12x^8 + 69x^7 - \dots - 651x^2 + 180x - 27$ | 9 | **no** | 27 | no | n/a |
| 4/3 | $x^{20} - 35x^{19} + 589x^{18} - \dots - 35x + 1$ | 20 | yes | 1 | yes | ✅ 20/20 |

Every entry reproduces the 2026-09-09 H4/H5 table, which was obtained by a **different** method
(600-digit LLL and the boundary-system product). $x^3 - 4x^2 + 6x - 2$ at $\alpha = 3$ and
$\deg 20$ palindromic at $4/3$ match exactly. $C(3/2) = 0.2518481658362864629\ldots$ also
reproduces the value recorded in `2026-04-11-polynomial-invariants/RUIN-THEORY-RATIONAL.md`.

### 4.3 Against a completely independent algorithm — `06_paclet_crosscheck.wl` / `06_output.txt`

`Orbit`BeattyBarrierConstant` computes $C(\alpha)$ from the Sparre Andersen series — no kernel
roots, no subsets. The closed form agrees to $\ge 28$ digits at **11/11** slopes
$3/2, 5/2, 4/3, 7/3, 5/4, 8/5, 12/7, 22/7, 17/12, 41/29, 99/70$, and is 5–300× faster
(0.00–0.30 s of root-finding vs 0.02–7.55 s of series). Convergent check: $C(99/70) =
0.21087473848\ldots$ and $C(41/29) = 0.21086631223\ldots$ bracket the paper's
$C(\sqrt2) = 0.210868174592$.

### 4.4 Superseded morning scripts

`01_unit_mechanism.wl`, `02_norm_exponent.wl`, `03_complement_involution.wl` (outputs
`01_output.txt`–`03_output.txt`) are the numerics of §0.1. They are **logically superseded** by the closed form — the
"unit" $u_S = \prod_{i\in S}\Phi(y_i)^{-1}$ they measured is now explicit — but kept because
they are what motivated the derivation, and because `02` is the run that exposed the per-orbit
norm anomaly.

---

## 5. Consequences for the paper

`docs/papers/lattice-paths-beatty-barrier.tex`, §Open questions. Proposed, **not applied** —
Jan's call.

1. **Open question 3 (palindromic) is fully resolved and should be replaced by a theorem.**
   Its current text asks "does this hold for all rational slopes?"; the answer is no (2026-09-09
   H4, fails at $\alpha = 3$), and the correct statement — $p = q+1 \Rightarrow$ palindromic —
   is now proven in §3.4. Only the converse remains open, and in a sharper form.
2. **Open question 4 (degree growth) gets a partial answer.** The conjugates are exactly the
   $\binom{n}{q}$ subset products $\Pi_S(1)$, so $\deg C(p/q) \mid$ — more precisely divides the
   orbit decomposition of — $\binom{n}{q}$, with equality iff $\prod_S (x - \Pi_S(1))$ is
   irreducible. That explains the observed $6, 9, 20, 28, 35, 70, 84, 252$ and why $5/2$ (degree
   9, not 15) is the exception in the sample.
3. **A new proposition: the closed form itself.** $C(p/q) = \prod_{|y_i| < 1} (1 - y_i)$ over
   the sub-unit roots of $y^{p+q} - 2y^q + 1$. This is a better *definition* than the boundary
   system: algebraicity is immediate, the norm is immediate, and it is the cheapest known
   evaluation (§4.3).
4. **Norm proposition:** $\prod_{\text{all } S} C_S = (p-q)^{\binom{n-1}{q-1}}$, which
   specialises to the empirical $e = dq/n$ exactly when the subset-product polynomial is
   irreducible — and which **corrects** the implicit reading that $e = dq/n$ holds orbit-wise
   (it does not; see §3.4 A5 and `02_output.txt`).
5. **Possible bearing on open question 1 (irrational slopes).** The closed form is a product
   over sub-unit kernel roots, an object that survives $q \to \infty$ along convergents in a way
   the $\binom{n}{q}$-fold conjugate set does not. Whether $\prod_{|y_i|<1}(1-y_i)$ has a limit
   object at irrational $\alpha$ is **speculative** and gate-check #5 has not been run on it.

---

## 6. Literature check — DONE (2026-09-21)

**Verdict: the shape is NOT new; the arithmetic of the conjugates appears to be.**

### 6.1 The product-over-small-roots shape is standard, and explicitly a metatheorem

- **Banderier & Wallner**, *The kernel method for lattice paths below a line of rational slope*
  (arXiv:1606.08412; Springer 2019) — `papers/banderier-wallner-rational-slope-2019.pdf`.
  **Metatheorem 8.8:** "Constrained lattice paths have an algebraic generating function,
  expressible in terms of **Schur functions (a symmetric function involving the small branches
  of the kernel)**." Their Lemma 8.3 gives meander generating functions as Schur polynomials
  $s_\lambda(u_1(z),\dots,u_a(z))$ in the small roots, obtained by the kernel method plus
  Cramer's rule — structurally the same manoeuvre as §3.2 here.
- **Banderier, Lackner & Wallner**, *Latticepathology and Symmetric Functions* (AofA 2020,
  LIPIcs 159:2) — saved as `papers/banderier-lackner-wallner-latticepathology-2020.pdf`.
  Systematises exactly this: $e_k, h_k, s_\lambda$ under the "kernel root specialization"
  $x_i = u_i(z)$. Our $C = \prod_{i \in S_0}(1-y_i) = \sum_k (-1)^k e_k(\text{small roots})$ is
  a specialization in that family.

**Consequence:** §5 item 3 must be *presented* as an instance of the Banderier–Flajolet /
Banderier–Wallner framework, with those citations, not as a new kind of formula. A cleaner
phrasing that makes the membership obvious: factor $N = N_-N_+$ into small- and large-root
parts; then $C(p/q) = N_-(1)$ and $N_-(1)\,N_+(1) = N(1) = p-q$.

### 6.2 Studying the algebraic nature of these constants is also established practice

Banderier–Wallner §6 compute the minimal polynomials of Knuth's constants $\kappa_1, \kappa_2$
by resultants — $23x^5 - 41x^4 + 10x^3 - 6x^2 - x - 1$ — and their **Galois groups (both
$S_5$)**, concluding there is no radical closed form. So "minimal polynomial of the asymptotic
constant" is a question already asked in this literature. Their constants are for a *different*
quantity (length-$n$ paths below slope 2/5, Knuth's AofA'2014 problem #4), not the $(n,n)$
diagonal constant.

### 6.3 What I could not find anywhere

1. Conjugates expressed as products over **arbitrary $q$-subsets of all $n$ roots** (mixing
   small and large). Every source specialises only at the small roots.
2. **Norms / units** of these constants.
3. **Self-reciprocity** of the minimal polynomial, or any criterion like $p = q+1$.
4. $Q_S(1) = 2$ or an equivalent prefactor-free statement.

### 6.4 Negative and positive external checks

| query | result |
|---|---|
| OEIS, decimal `0.251848165836286` ($C(3/2)$) | no results |
| OEIS, coefficients `1,-10,39,-69,39,-10,1` | no results |
| OEIS, decimal `0.4563109873` ($C(3)$) | no results |
| OEIS **A127927** (slope 2 diagonal) | **`a(n) ~ 4^n/(φ²√(πn))`**, Kotesovec 2018-05-01 |

A127927 is a genuine independent confirmation: $C(2) = 1/\varphi^2 = 0.3819660112\ldots$ is
exactly the closed form's value at $\alpha = 2$, published, by a different author, from a
different method. (It is also the only slope of the family in OEIS — consistent with the
paper's open question 5.)

The announced companion **Banderier & Wallner, *Lattice paths below a line of irrational
slope*, ref. [15] "in preparation"** is cited in both the 2019 paper and Wallner's dissertation
and still has not appeared — same conclusion as the 2026-09-09 check.

---

## 7. Open  *(superseded by §11 — kept for the record of where round 1 stood)*

- ~~**Converse of A7:**~~ **RESOLVED** in §11.3: proven whenever $P$ is irreducible, and verified
  directly at $5/2$, the only scanned slope where it is not. Confirmed 31/31.
- ~~**Per-orbit norm law:**~~ **RESOLVED** in §11.2: the split is governed by the factorisation
  $N = \prod_j N_j$ and the values $N_j(1)$; at $5/2$ the types $(2,0), (1,1), (0,2)$ carry
  $\lvert N_1(1)\rvert^2 = 9$, $\lvert N_1(1)N_2(1)\rvert^3 = 27$, $\lvert N_2(1)\rvert^2 = 1$.
- **Irreducibility:** when is $\prod_S (x - \Pi_S(1))$ irreducible? Reducible at $5/2$
  ($15 = 3+3+9$); irreducible at $3/2, 4/3, 5/3, 7/2, 5/4, 7/3, 6/5$. *(An earlier draft of
  this line also listed $\alpha = 3$ as reducible — wrong: at $q = 1$ the product polynomial is
  $\widetilde N$ itself, degree $3 = \binom{3}{1}$, and §4.2 shows the minimal polynomial has
  degree 3, so it is irreducible.)*
- **Paclet:** `BeattyBarrierConstant` could gain `Method -> "KernelRoots"` for rational slopes
  (§4.3 timings). Would need `.wlt` tests anchored against the existing `"Series"` method.

### Considered and rejected

- **Proving the converse via the norm formula alone.** Killed by `02_output.txt`: the formula
  constrains only $\prod_{\text{all }S} C_S$, and individual orbits can be units when
  $p - q \ge 2$. Any converse proof must use the specific subset $S_0 = \{|y_i| < 1\}$, not just
  norms.
- **Reading the $u_S$ "unit" as an independent object.** It is $\prod_{i\in S}\Phi(y_i)^{-1}$
  with $\Phi(y) = 1 + \dots + y^{q-1}$; once the closed form is known it carries no information
  the $y$-coordinate does not already carry. The morning's "$C_S = \text{unit} \cdot
  \prod(1-t_i)$" framing is the $t$-coordinate shadow of a cleaner $y$-coordinate fact.

---

## 8. Round 2 — pre-registered hypotheses (written before `07`/`08` were run)

The open items of §7 all reduce to one computation: get $P(x) = \prod_{|S|=q}\bigl(x -
\Pi_S(1)\bigr)$ **exactly**, for many slopes, and factor it. High-precision + LLL already failed
at degree 70 (2026-09-09 script 03). The exact route:

> Let $z_i = 1 - y_i$, roots of the monic $\widetilde N(z) := (-1)^n N(1-z)$. Then
> $C_S = \prod_{i\in S} z_i$, and the multiset $\{\prod_{i\in S} z_i : |S| = q\}$ is exactly the
> eigenvalue multiset of the **$q$-th compound (exterior power) $\Lambda^q(A)$** of the
> companion matrix $A$ of $\widetilde N$. So
> $$P(x) = \det\bigl(xI - \Lambda^q(A)\bigr),$$
> an exact integer characteristic polynomial — no roots, no precision.

| # | statement | status |
|---|---|---|
| **B1** | $P$ from the compound matrix has integer coefficients, and reproduces §4.2 exactly at $3/2$, $5/2$, $4/3$ (methodology control) | ✅ CONFIRMED |
| **B2** | **Converse of A7:** for every coprime $p > q$ with $p - q \ge 2$, $C(p/q)$ is *not* an algebraic unit and its minimal polynomial is *not* palindromic. So palindromic $\iff$ unit $\iff p = q+1$ | ✅ CONFIRMED 31/31, and ✅ **PROVEN** where $P$ is irreducible (§11.3) |
| **B3** | $\lvert N(C(p/q))\rvert$ is a power of $p-q$ at every slope, with exponent $\deg(C)\cdot q/n$ whenever $P$ is irreducible | ✅ CONFIRMED 31/31 |
| **B4** | *(exploratory, no prediction offered)* characterise when $P$ is reducible. Known so far: reducible at $5/2$ only | ✅ RESOLVED — $P$ reducible $\Leftarrow$ $N$ reducible, via the type decomposition (§11.2) |
| **B5** | $\deg C(p/q) = \binom{n}{q}$ whenever $P$ is irreducible | ✅ CONFIRMED 31/31 |

**What would falsify B2:** a single slope with $p-q \ge 2$ whose $C$ has $\lvert N(C)\rvert = 1$,
or a palindromic minimal polynomial. This is the load-bearing test; B2 is the direction the
2026-09-09 session left open and the one §3.4 could *not* prove.

**Scan:** all coprime $p > q \ge 1$ with $\binom{n}{q} \le 300$, $n = p+q-1$ — 26 slopes, versus
the 11 of 2026-09-09. Includes the $p = q+1$ controls $2, 3/2, 4/3, 5/4, 6/5$.

**Note on the proof of one half.** §3.4 proves $p = q+1 \Rightarrow$ palindromic. A cleaner
proof that $p = q+1 \Rightarrow C$ is a *unit* came out of the literature rephrasing §6.1:
$N_-(1)\,N_+(1) = N(1) = p-q$, and both factors are algebraic integers, so at $p - q = 1$ their
product is $1$ and each is a unit. The palindromic statement is strictly stronger than the unit
statement, so B2 as phrased tests both implications at once.

---

## 10. Round 3 — pre-registered hypotheses (written after seeing the $5/2$ split, before `08`)

Round 2 left one anomaly: $5/2$ is the **only** reducible $P$ in 29 slopes, splitting
$15 = 3 + 3 + 9$. That is exactly the shape of "$N$ itself factors into two cubics, and the
$q$-subsets split by how many roots they take from each factor":
$\binom{3}{2} = 3$, $\binom{3}{2} = 3$, $3\cdot 3 = 9$.

Write $N = \prod_{j=1}^m N_j$ for the irreducible factorisation over $\mathbb Q$, $n_j = \deg N_j$,
and call the **type** of a $q$-subset the vector $\tau = (k_1,\dots,k_m)$, $k_j$ = how many of its
roots come from $N_j$, $\sum_j k_j = q$.

| # | statement | status |
|---|---|---|
| **C1** | $P$ is reducible $\iff$ $N$ is reducible, and $P$'s factor-degree multiset is the type decomposition: type $\tau$ contributes $\prod_j \binom{n_j}{k_j}$ conjugates | ✅ ($\Leftarrow$ proven + verified at $5/2$; $\Rightarrow$ still needs Galois transitivity) |
| **C2** | the type-$\tau$ block has constant term $\prod_j \lvert N_j(1)\rvert^{\,k_j \prod_l \binom{n_l}{k_l} / n_j}$. At $5/2$ with $\lvert N_1(1)\rvert = 1, \lvert N_2(1)\rvert = 3$ this predicts $1, 9, 27$ — the three values `02_output.txt` measured | ✅ CONFIRMED (post hoc, so weak evidence — see the honesty note) |
| **C3** | **adversarial test of B2.** Since $\prod_j N_j(1) = p-q$ and $C = \prod_{\text{small}}(1-y_i)$, $C$ can be a unit with $p - q \ge 2$ **only if** every factor $N_j$ with $\lvert N_j(1)\rvert \ge 2$ contains *no* small root. Search for such a slope | ✅ NO COUNTEREXAMPLE in 244 slopes |

**C3 is the sharpest available attack on the converse.** If no such slope exists in a wide scan,
B2 gains real support and the proof target becomes precise: *show that a rational factor of $N$
whose value at 1 exceeds 1 in absolute value must contain a small root.* If such a slope does
exist, B2 is falsified and the 2026-09-09 conjecture dies.

**Census range:** all coprime $p > q \ge 1$ with $p + q \le 40$ (589 slopes) for the
factorisation and small-root distribution; the type predictions C1/C2 are checked on the
reducible slopes with $\binom{n}{q} \le 300$.

**Honesty note:** C1 and C2 were formed *after* seeing the $5/2$ numbers (post hoc), so the
$5/2$ agreement is not evidence for them; only the other reducible slopes are. C3 is a genuine
pre-registered search with a stated falsification condition.

---

## 11. Round 2 + 3 results

### 11.1 The scan — `07_compound_scan.wl` / `07_output.txt`, repaired in `08` Part D

31 slopes, $\binom{n}{q} \le 300$, exact integer characteristic polynomials of $\Lambda^q(A)$.
Two slopes ($10/3$, $11/3$) initially reported "no factor vanishes at $C$" — a precision
artefact of testing a degree-220/286 polynomial with huge coefficients against a 120-digit $C$;
repaired in `08` Part D with 600-digit $C$ and a *relative* residual, both irreducible and
conforming.

| # | verdict |
|---|---|
| **B1** | ✅ integer coefficients throughout; reproduces §4.2 at $3/2$, $5/2$, $4/3$ |
| **B2** | ✅ **CONFIRMED 31/31.** `UNIT` and `PALIN` occur at exactly $2, 3/2, 4/3, 5/4, 6/5$ — precisely the $p = q+1$ slopes. All 26 slopes with $p-q \ge 2$ are neither |
| **B3** | ✅ **31/31**, $\lvert N(C)\rvert = (p-q)^{dq/n}$ exactly, up to $3^{84}$ at $7/4$ and $8^{78}$ at $11/3$ |
| **B4** | → resolved in §11.2 |
| **B5** | ✅ $\deg C = \binom{n}{q}$ at every slope except $5/2$ |

### 11.2 Why $5/2$ is special — `08_factor_census.wl`, `09_trinomial_irreducibility.wl`

- **D1 ✅ CONFIRMED, and far beyond the pre-registered range.** Over **all 1521 coprime slopes
  with $p+q \le 100$**, $N$ is reducible at **exactly one**: $5/2$.
- **D2.** $y^7 - 2y^2 + 1 = (y-1)(y^3+y+1)(y^3+y^2-1)$, verified by expansion. The two cubics are
  the reciprocals of the **plastic** ($y^3-y-1$) and **supergolden** ($y^3-y^2-1$) minimal
  polynomials; $N_1(1) = 3$, $N_2(1) = 1$, and each contains exactly **one** small root.
- **C1 ✅** (on the one slope it can be tested): types $(0,2), (1,1), (2,0)$ predict block degrees
  $3, 9, 3$ summing to $\binom{6}{2} = 15$ — the observed split of $P$ at $5/2$.
- **C2 ✅**: predicted block constants $1, 27, 9$, product $243 = 3^{\binom 5 1}$ — the multiset
  `02_output.txt` measured ($1, 9, 27$). $C(5/2)$ sits in the **mixed** type (one small root from
  each cubic), which is why its norm is $27$ and not $1$.
- **C3 ✅ no counterexample.** No slope in the 244-slope census has an irreducible factor with
  $\lvert N_j(1)\rvert \ge 2$ and zero small roots — the only way $C$ could be a unit with
  $p - q \ge 2$.
- **D3 ✅** the $\binom{n}{q}$ conjugate values are pairwise distinct at all ten spot-checked
  slopes (min separation $5\cdot10^{-3}$ at $6/5$), so "Galois transitive on $q$-subsets" and
  "$P$ irreducible" coincide here.

### 11.3 The converse is now a theorem, modulo one irreducibility statement

> **Proposition.** Suppose $P(x) = \prod_{|S|=q}\bigl(x - \Pi_S(1)\bigr)$ is irreducible over
> $\mathbb Q$. Then every $\Pi_S(1)$ is a conjugate of $C(p/q)$, so
> $$\lvert N(C(p/q))\rvert = \prod_{|S|=q}\lvert\Pi_S(1)\rvert = (p-q)^{\binom{n-1}{q-1}},$$
> which equals 1 iff $p = q+1$. Hence $C$ is an algebraic unit $\iff p = q+1$; and since a
> palindromic minimal polynomial forces constant term $\pm1$, *palindromic $\Rightarrow p = q+1$.*
> With §3.4 (the converse implication, proven unconditionally): **palindromic $\iff p = q+1$.**

At the single scanned slope where $P$ is *not* irreducible, $5/2$, the conjecture holds by direct
computation ($\lvert N(C)\rvert = 27$, not palindromic), and §11.2 explains why: $C$ lands in the
mixed type, which carries all of the $3$-mass.

So the 2026-09-09 conjecture is **proven for all 31 scanned slopes**, and in general it is
reduced to:

> **Open (irreducibility).** Is $P$ irreducible for every coprime $p > q$ except $(5,2)$?
> By C1 the reducibility of $N$ forces that of $P$; the converse direction needs
> $\mathrm{Gal}(N)$ to be transitive on $q$-subsets.

### 11.4 Literature on the irreducibility question

The sub-question "$N$ irreducible except at $(p,q) = (5,2)$" is a **classical trinomial
question**, and lands on a known boundary:

- Selmer (1956), Ljunggren (1960), Tverberg (1960) settle $x^n \pm x^m \pm 1$ — coefficient
  $\pm1$, **not our case**.
- **A. Schinzel**, *On the reducibility of polynomials and in particular of trinomials*, Acta
  Arith. **11** (1965) 1–34 — explicitly treats $x^n - 2x^m + 1$. The right reference; I could
  not obtain the text.
- **A. Bremner**, *On trinomials of type $x^n + Ax^m + 1$*, Math. Scand. **49** (1981) 145–155 —
  determines all such trinomials with an irreducible cubic factor, which is exactly the shape of
  our $(7,2)$ exception. **But the finiteness theorem is stated for $\lvert A\rvert > 2$**, so
  $A = -2$ is precisely the excluded boundary case.
- Perron: $x^n + ax \pm 1$ is irreducible for $\lvert a\rvert \ge 3$, and for $\lvert a\rvert = 2$
  provided $\pm1$ are not roots — our $q = 1$ family $x^{p+1} - 2x + 1$ has the root $1$, and the
  quotient $y^p + \cdots + y - 1$ is the classical (irreducible) multinacci polynomial.

**Verdict:** do not claim D1 as new. Present it as a conjecture with the Schinzel/Bremner
citations and the explicit note that $\lvert A\rvert = 2$ sits outside Bremner's hypothesis.
Checking Schinzel 1965 directly is the one outstanding literature task.

### 11.5 Paclet

`BeattyBarrierConstant` gains `Method -> "KernelRoots"` (rational slopes, weak barrier;
messages `::ratonly`, `::weakonly`, `::smallroots` otherwise). 8 new tests in
`Tests/BeattyBarrier.wlt` anchored on the exact `Root` values, on cross-method agreement at
$7/4$ and $22/7$ to $10^{-35}$, on the identity $\prod_{\text{all }i}(1-y_i) = p-q$, and on both
failure modes. Suite **523/523**.

---

## 12. Open after round 3

1. **Irreducibility of $P$** (the only thing between §11.3 and an unconditional theorem). Splits
   into: (i) is $N$ irreducible for all coprime $p>q$ except $(5,2)$? — a trinomial question at
   the $\lvert A\rvert = 2$ boundary Bremner's theorem excludes, with Schinzel 1965 the reference
   to check; (ii) when $N$ is irreducible, is $\mathrm{Gal}(N)$ transitive on $q$-subsets?
   Computing $\mathrm{Gal}(N)$ for small $n$ (is it $S_n$?) is the obvious next experiment and is
   cheap.
2. **A second sporadic?** $5/2$ is unique for $p+q \le 100$. Pushing the census to $p+q \le 300$
   is cheap and would either strengthen the conjecture or find the second exception. A negative
   answer would make "$(7,2)$ is the only one" worth an OEIS-style note.
3. **Irrational slopes** (paper's open question 1). The closed form is a product over the $q$
   sub-unit roots; along convergents $p_k/q_k$ of an irrational $\alpha$, $q_k \to \infty$ so the
   number of factors grows. *Channel-match gate (#5): the closed form answers "what algebraic
   number is $C$ at a rational slope", whereas the irrational question asks for an analytic limit
   object. These are different channels, and the $\binom{n}{q}$ conjugate set has no limit.* What
   might survive is $N_-(1)$ as $N_-$ tends to an infinite product — speculative, would need
   (a) a convergence statement for the small-root factor and (b) a reason the limit is not just a
   restatement of the Sparre Andersen series. Not pursued.
4. **Considered and rejected (round 3).**
   - *Proving the converse from the norm alone, without irreducibility.* At $5/2$ one Galois
     orbit is genuinely a unit while $p - q = 3$, so no argument that ignores which orbit $C$
     lies in can work. The type decomposition is not optional.
   - *Reading the $(7,2)$ exception as structural.* The two cubics are the plastic and
     supergolden reciprocals — the two smallest Pisot-adjacent cubics — which is suggestive, but
     a single data point in 1521 is a coincidence until a second one appears. Recorded, not
     pursued.

---

## 13. Round 4 — the converse becomes a theorem, slope by slope

### 13.1 Integer slopes are done unconditionally

For $q = 1$ the subsets are singletons, so
$$P(x) = \prod_i \bigl(x - (1-y_i)\bigr) = \widetilde N(x),$$
and $y \mapsto 1-z$ is a linear change of variable: **$P$ is irreducible exactly when $N$ is.**
And for $q = 1$, $N(y) = y^p + y^{p-1} + \dots + y - 1$ is, up to sign, the *reciprocal of the
multinacci polynomial* $y^p - y^{p-1} - \dots - 1$, whose irreducibility is classical; the
reciprocal of an irreducible polynomial with non-zero constant term is irreducible.

So the Proposition of §11.3 applies to every integer slope, where it gives
$\lvert N(C(k))\rvert = (k-1)^{d q/n} = k-1$. Hence:

> **Theorem (integer slopes, unconditional).** For every integer $k \ge 2$, the minimal
> polynomial of $C(k)$ is palindromic $\iff k = 2$, and $C(k)$ is an algebraic unit $\iff k = 2$.

### 13.2 Rational slopes: Dedekind + Jordan certificates — `11_galois_dedekind.wl`

For $q \ge 2$ the Proposition needs $\mathrm{Gal}(N)$ transitive on $q$-subsets. Certified
*per slope*, rigorously, from factorisation types mod primes $r \nmid \operatorname{disc} N$:

- type $(1, n-1)$ $\Rightarrow$ an $(n-1)$-cycle $\Rightarrow$ the point stabiliser is transitive
  on the rest $\Rightarrow$ $\mathrm{Gal}$ is 2-transitive, hence **primitive**;
- type $(c, 1^{\,n-c})$ with $c$ prime, $c \le n-3$ $\Rightarrow$ a $c$-cycle; primitive +
  $c$-cycle $\Rightarrow$ $\mathrm{Gal} \supseteq A_n$ (**Jordan**). For small $n$ the $c = 2$
  case gives $\mathrm{Gal} = S_n$ directly.

Both $A_n$ and $S_n$ are transitive on $q$-subsets for $q \le n-2$, and here $q \le n/2$ always
(since $q < p$, $n = p+q-1$). With the distinctness of the $\Pi_S(1)$ (D3), $P$ is irreducible.

**Result:** of the 137 coprime slopes with $p+q \le 30$, $n \ge 3$ — **125 certified**, 1 is the
reducible $5/2$, and 11 are *not certified*. Certificates use primes up to 17123.

> **Theorem (certified slopes).** At each of those 125 slopes, "minimal polynomial of $C(p/q)$
> palindromic $\iff p = q+1$" is **PROVEN**, not merely verified. The 2026-09-09 conjecture
> stood at 11 slopes verified; it now stands at 125 proven plus $5/2$ proven by direct
> computation.

**The 11 uncertified are a limitation of the method, not counterexamples.** Frobenius cycle types
of the required shape have density $\sim 1/(c\,(n-c)!)$ in $S_n$, so Dedekind stops exhibiting
them as $n$ grows — the first attempt, which insisted on a transposition, certified only 8 of
137 for exactly this reason. Three of the eleven ($19, 25, 29$) are integer slopes and are
already covered unconditionally by §13.1; the remaining eight are
$23/3, 21/4, 21/5, 13/7, 19/7, 11/9, 15/11, 19/11$.

### 13.3 Extended census — `10_extended_census.wl`

- **E1 ✅** $N$ is reducible at exactly **one of 6115** coprime slopes with $p + q \le 200$:
  still only $5/2$.
- **E2 ✅ all 12 band slopes completed**, $300 < \binom{n}{q} \le 1000$: $25/2, 27/2, 29/2,
  13/3, 7/5, 9/4, 31/2, 14/3, 8/5, 16/3, 7/6, 17/3$ — conjugate counts 325 to 969,
  char-polynomial times 27 s to 2460 s. **Every one has $P$ irreducible** and
  $\lvert N(C)\rvert = (p-q)^{dq/n}$ exactly. The eleven with $p-q \ge 2$ are neither units nor
  palindromic; the twelfth, $7/6$, is the $p = q+1$ control and comes back **`UNIT` and
  `PALIN` at degree 924** — the highest-degree confirmation of §3.4 obtained today.
  *(An earlier draft of this line reported only 8 of 12, having read the output file while the
  run was still going; the run in fact finished.)*

**Running total for B2:** 31 (script 07) + 12 (script 10) = **43 slopes**, all conforming; 125 of
them proven rather than verified (§13.2), plus every integer slope unconditionally (§13.1).

---

## 14. Paclet: exact results (Jan's suggestion, 2026-09-21)

The closed form makes $C(p/q)$ an *algebraic number*, so the natural return value is the number
itself, not 20 digits of it. `WorkingPrecision -> Infinity` now does that:

```mathematica
BeattyBarrierConstant[3/2, Method -> "KernelRoots", WorkingPrecision -> Infinity]
(* Root[1 - 10 #1 + 39 #1^2 - 69 #1^3 + 39 #1^4 - 10 #1^5 + #1^6 &, 1] *)

BeattyBarrierConstant[2, Method -> "KernelRoots", WorkingPrecision -> Infinity]
(* (3 - Sqrt[5])/2  -- Mathematica radicalises the low-degree cases by itself *)
```

**Why a limit, and where it sits.** Selecting the small roots exactly (`SolveValues` +
`Abs[#] < 1`) is instant at every slope tested, including $22/7$ (degree 28 kernel). Collapsing
the product of $q$ `Root` objects into one is the expensive step, and its cost is governed by
the degree $\binom{n}{q}$ of the answer. Measured:

| $\binom{n}{q}$ | 66 | 91 | 120 | 210 | 252 |
|---|---|---|---|---|---|
| `RootReduce` | 0.5 s | 1.0 s | 2.5–6.9 s | 119 s | > 300 s |

So `"Reduce" -> Automatic` (the default) collapses when $\binom{n}{q} \le 120$ and otherwise
returns the **unreduced exact product** with a `::unreduced` message naming the degree —
deterministic, never hanging, and still exact. `"Reduce" -> True` forces the collapse,
`False` suppresses it. `WorkingPrecision -> Infinity` with `"Series"` or
`"DynamicProgramming"` is refused (`::exactmethod`) rather than silently approximated.

One wrinkle, documented in the usage: the unreduced form is a product over complex-conjugate
small roots, so it is exactly real but numericises with a `0.*I` tail; `RootReduce` or `Re`
removes it.

7 further tests (exact value at $3/2$ and $2$, degrees 20 and 9 at $4/3$ and $5/2$,
exact-vs-numeric agreement at $7/3$, the unreduced path at $6/5$, `"Reduce" -> False`, and the
`::exactmethod` refusal). Suite **530/530**.

**Assessment of the suggestion:** worth it, and for a reason beyond convenience — the degree of
the returned `Root` *is* the invariant this session is about, so `MinimalPolynomial` on the
result now reproduces §11's table directly from the paclet, and the palindromy of that
polynomial is readable with `CoefficientList` + `Reverse`. The numeric path is unchanged and
remains the default.

---

## 15. Round 5 — irrational slopes: is there an infinite-product closed form?

Jan's question. §12 item 3 had parked this on a channel-match gate; Jan asked for it, which
overrides the gate, and the gate turns out to have been aimed at the wrong target (a product
over *kernel roots*), while a different product does exist.

**Two facts already on record, in different coordinates.** 2026-09-09 H2:
$2C(\alpha) = \prod_{r \in \mathbb Q,\, r > \alpha} \Phi_r\bigl(2^{-(p_r+q_r)}\bigr)^{-1}$,
Bizley's jump generating function, valid for *every* real $\alpha$ — verified there within the
Sparre Andersen tail bound at $3, 5/2, 2$. And H3: $\Phi_{p/q}(2^{-(p+q)})/2 =
\lvert t_1\cdots t_q\rvert^{1/q}$ over the sub-unit master roots. Since $t_i = y_i^{\,q}$,
$\lvert t_1\cdots t_q\rvert^{1/q} = \lvert\prod_{i \in S_0} y_i\rvert$ — so the Euler factor is
the **product of the small kernel roots**, exactly as $C$ itself is the product of
$(1 - y_i)$ over the same roots.

| # | statement | status |
|---|---|---|
| **G1** | $\Phi_{p/q}(2^{-(p+q)})/2 = \bigl\lvert \prod_{i \in S_0} y_i \bigr\rvert = \lvert N_-(0)\rvert$, the $y$-coordinate form of H3 | ✅ 20 digits, 11 slopes |
| **G2** | hence, for every real $\alpha$, $\;2C(\alpha) = \prod_{r \in \mathbb Q,\, r>\alpha} \bigl(2\lvert N_-^{(r)}(0)\rvert\bigr)^{-1}$, with $N_-^{(r)}$ the small-root factor of the kernel at $r$. Test at $\varphi$ and $\sqrt2$ against the paper's 12-digit DP values | ✅ (my first truncation bound was wrong; see §15.1) |
| **G3** | along convergents $p_k/q_k \to \alpha$ the small roots approach the unit circle. Sharp prediction from G1: $\prod_i \lvert y_i\rvert \to 1/2$, so $\sum_i (1 - \lvert y_i\rvert) \to \log 2$ and the **mean** of $1 - \lvert y_i\rvert$ decays like $(\log 2)/q$ | ✅ CONFIRMED, prediction hit exactly |
| **G4** | consequently there is **no** convergent infinite product over kernel roots for irrational $\alpha$: the root set has $q \to \infty$ elements, each factor $1 - y_i \to 1$, and $\sum \log\lvert 1-y_i\rvert$ has a vanishing leading term (Jensen: $\int \log\lvert 1-e^{i\theta}\rvert\,d\theta = 0$), so $C(\alpha)$ is a *subleading Szegő-type constant*, not a product limit. The Euler product over $\mathbb Q$ is the right answer to Jan's question | ✅ CONFIRMED; KS discrepancy $1.03/q$, cancellation ratio $\sim q/2$ |

**What would falsify G2:** disagreement with $C(\varphi) = 0.268433656297\ldots$ or
$C(\sqrt2) = 0.210868174592\ldots$ beyond the truncation bound.
**What would falsify G4:** the small roots *not* equidistributing, or $\sum \log\lvert 1-y_i\rvert$
converging term-by-term.

### 15.1 Results — `12_irrational_euler_product.wl`, `13_euler_convergence.wl`

**G1 ✅ CONFIRMED to 20 digits at 11 slopes** ($2, 3, 3/2, 5/2, 4/3, 5/3, 7/3, 5/4, 7/4, 7/5, 8/5$):

$$\frac{\Phi_{p/q}\bigl(2^{-(p+q)}\bigr)}{2} \;=\; \Bigl\lvert \prod_{i \in S_0} y_i \Bigr\rvert
  \;=\; \lvert N_-(0)\rvert .$$

So the two ends of the small-root factor carry the two constants: $N_-(1) = C(p/q)$ and
$\lvert N_-(0)\rvert = \Phi/2 = C/(2C^-)$, the Bizley jump ratio. Together with §3.4 this is a
tidy dictionary — the *value* at 1 is the constant, the *value* at 0 is the jump.

**G2 ✅ CONFIRMED — after my first truncation was wrong.** Script 12 cut the product at
$p+q \le 44$ assuming the factors decay like $2^{-(p+q)}$ and got errors of $5\cdot10^{-3}$
against a claimed bound of $2\cdot10^{-12}$. The error was mine: the factor's leading term is
$\binom{p+q}{p}(p+q)^{-1}2^{-(p+q)}$, and with $\beta = \alpha/(1+\alpha)$ the binomial is
$2^{(p+q)H(\beta)}$, so the factors decay like $2^{-(p+q)(1-H(\beta))}$ — and
$2^{-(1-H(\beta))} = \mu(\alpha)^{1/(\alpha+1)}$, i.e. **the truncation error is the Cramér rate
$\mu(\alpha)^{q_{\max}}$**, the same rate that governs everything else in the paper. That is slow
precisely when $\alpha$ is near 1.

Redone with truncation $B$ up to 150 (script 13), the partial products converge monotonically,
no plateau:

| $B$ | $\pi$ | $\sqrt3$ | $\varphi$ | $\sqrt2$ |
|---|---|---|---|---|
| 30 | 9.1e−5 | 6.5e−3 | 9.3e−3 | 2.1e−2 |
| 70 | 1.4e−7 | 5.8e−4 | 1.3e−3 | 5.3e−3 |
| 110 | 2.5e−10 | 7.8e−5 | 2.5e−4 | 1.7e−3 |
| 150 | **2.3e−15** | 1.3e−5 | 5.6e−5 | 6.9e−4 |

The ordering $\pi \ll \sqrt3 < \varphi < \sqrt2$ is exactly the ordering of $\mu(\alpha)$, and the
observed decay per $\Delta B = 20$ (ratios $\approx 17$–$21$ at $\pi$, $\approx 2.1$ at
$\varphi$, $\approx 1.6$ at $\sqrt2$) matches $\mu^{\Delta B/(\alpha+1)}$ with the polynomial
correction. **So yes — there is an infinite-product closed form valid at irrational $\alpha$:**

$$\boxed{\;2C(\alpha) \;=\; \prod_{r \in \mathbb Q,\; r > \alpha}
   \Bigl(2\bigl\lvert N_-^{(r)}(0)\bigr\rvert\Bigr)^{-1}
   \;=\; \prod_{r \in \mathbb Q,\; r>\alpha} \Phi_r\bigl(2^{-(p_r+q_r)}\bigr)^{-1}\;}$$

with $2C^-(\alpha)$ the same product over $r \ge \alpha$. This is 2026-09-09's H2 (there tested
only at the *rational* $3, 5/2, 2$); what is new is (a) the kernel-root reading of each factor
via G1, and (b) that it is now checked at four irrational slopes.

**G3 ✅ CONFIRMED, with the sharp prediction hit.** Along the convergents of $\varphi$:

| $p/q$ | $q$ | $\prod_i\lvert y_i\rvert$ | $\sum_i(1-\lvert y_i\rvert)$ | $\sum/\log 2$ |
|---|---|---|---|---|
| 8/5 | 5 | 0.508806 | 0.629721 | 0.90849 |
| 21/13 | 13 | 0.500935 | 0.672603 | 0.97036 |
| 55/34 | 34 | 0.500041 | 0.685823 | 0.98943 |
| 89/55 | 55 | 0.500004 | 0.688650 | 0.99351 |

$\prod\lvert y_i\rvert \to 1/2$ and $\sum(1-\lvert y_i\rvert) \to \log 2$ exactly as predicted,
so the mean of $1 - \lvert y_i\rvert$ decays like $(\log 2)/q$: **the small roots march onto the
unit circle.**

**G4 ✅ CONFIRMED — and this is the real answer to "why not a product over roots".** The
arguments are not merely equidistributed, they are nearly *equally spaced*: the
Kolmogorov–Smirnov discrepancy of $\{\arg y_i/2\pi\}$ is $1.03/q$ (the best possible order), and
the normalised gaps sit in $[0.9477,\,1.0359]$ at every convergent from $q = 5$ to $q = 89$.
Consequently, by Jensen ($\int_0^{2\pi}\log\lvert1-e^{i\theta}\rvert\,d\theta = 0$), the leading
term of $\sum_i \log\lvert 1-y_i\rvert$ vanishes and $\log C$ survives only as a *subleading
Szegő-type constant*. The cancellation is total and grows linearly:

| $p/q$ | 3/2 | 8/5 | 21/13 | 55/34 | 144/89 | 377/233 |
|---|---|---|---|---|---|---|
| $\sum_i\lvert\log\lvert1-y_i\rvert\rvert$ | 2.39 | 3.97 | 9.25 | 22.8 | 58.4 | 151.4 |
| $\bigl\lvert\sum_i\log\lvert1-y_i\rvert\bigr\rvert$ | 1.379 | 1.319 | 1.315 | 1.3152 | 1.31515 | 1.315151 |
| ratio | 1.74 | 3.01 | 7.03 | 17.4 | 44.4 | 115.1 |

The ratio grows like $q/2$. So there is **no** infinite product over kernel roots: the factors
$1 - y_i$ all tend to 1, their number tends to infinity, and the finite answer is pure
cancellation. A product over the *rationals* is the right object; a product over the *roots* is
not.

**By-product (practical).** $\sum_i\log\lvert1-y_i\rvert$ at $377/233$ gives
$\log C(\varphi) = -1.31515148570561\ldots$, i.e. $C(\varphi)$ to ~12 digits from one
degree-609 root-find — the error being the jump $J \asymp q^{-3/2}\mu^q \approx 10^{-11}$ at
$q = 233$, which is what is observed. Not obviously faster than the Sparre Andersen series
(~372 terms for the same accuracy, unbenchmarked), but conceptually different: it presents
$C(\alpha)$ as a limit of algebraic numbers of known degree $\binom{n}{q}$.

---

## 16. Round 6 — modular structure of the minimal polynomials (Jan's question)

Jan's `tab[p, {lo, hi}]` reduces the minimal polynomial of $C(p)$ mod the prime $p$ and
tabulates its values. Is the table predictable? Pre-registered before computing:

| # | statement | status |
|---|---|---|
| **M1** | for every integer $k \ge 2$, $\;\mathrm{mp}_k(x) = (-1)^{k+1}\bigl[(1-x)^{k+1} + 2x - 1\bigr]/x$ — because at $q=1$ the only conjugate is $1-y_i$, so $\mathrm{mp}_k = \pm N(1-x)$ | ✅ CONFIRMED k=2..10 |
| **M2** | for odd prime $p$: $\;\mathrm{mp}_p(x) \equiv x^p - x^{p-1} + 1 \equiv x + (x-1)\bigl(x^{p-1}-1\bigr) \pmod p$, by Frobenius $(1-x)^{p+1} \equiv (1-x^p)(1-x)$. Hence $\mathrm{mp}_p(t) \equiv t$ for $t \not\equiv 0$ and $\equiv 1$ for $t \equiv 0$: **Jan's table is the identity map on $\mathbb F_p$ with $0 \mapsto 1$** | ✅ CONFIRMED p=3..13, table verbatim |
| **M3** | $\mathrm{mp}_p$ has **no root** in $\mathbb F_p$ (from M2: $t \ne 0$ would need $t = 0$; $t=0$ gives 1), so no linear factors mod $p$. Its higher factorisation degrees: exploratory, no prediction | ✅ irreducible mod p, p=3..23 — Artin–Schreier |
| **M4** | rational slopes, $a/b$ with $a$ **prime**: Frobenius mod $a$ gives $\;(1-x)^{a+b} - 2(1-x)^b + 1 \equiv 1 - (1-x)^b\bigl(1+x^a\bigr) \pmod a$, so on $\mathbb F_a$ (where $t^a = t$) the kernel value is $1 - (1-t)^b(1+t)$ | ✅ CONFIRMED 12/12 |
| **M5** | is there a value-table law for the *minimal polynomial* $P$ of $C(a/b)$ itself when $b \ge 2$? Exploratory | ✅ RESOLVED as M5'' (Frobenius orbits on q-subsets), 16/21 exact + 5 refinements |

The point of M1/M2 is that at $q = 1$ nothing is mysterious: $\mathrm{mp}_k$ is an explicit
transform of a *trinomial*, and reducing a trinomial mod a prime dividing one of its exponents
is exactly where Frobenius bites. M4 asks whether that survives when $C$ stops being a single
root and becomes a $b$-fold subset product.

### 16.1 Results — `14_modular_structure.wl`, `15`, `16`

**M1 ✅ (k = 2..10).** At $q=1$ the only conjugate is $1-y$, so $\mathrm{mp}_k = \pm N(1-x)$:

$$\mathrm{mp}_k(x) \;=\; (-1)^{k+1}\,\frac{(1-x)^{k+1} + 2x - 1}{x}
 \;=\; (-1)^{k+1}(1-k) + \sum_{j=1}^{k} (-1)^{k+j}\binom{k+1}{j+1}x^{j}.$$

The coefficients are just **row $k+1$ of Pascal's triangle with alternating signs**, except the
constant term $\pm(k-1) = \pm(p-q)$ — which is the norm $\lvert N(C(k))\rvert = k-1$ of §11.

**M2 ✅ (p = 3, 5, 7, 11, 13).** Frobenius gives $(1-x)^{p+1} \equiv (1-x^p)(1-x)$, so

$$\mathrm{mp}_p(x) \;\equiv\; x^p - x^{p-1} + 1 \;=\; x + (x-1)\bigl(x^{p-1}-1\bigr) \pmod p,$$

and since $x^{p-1}-1 = \prod_{a \in \mathbb F_p^\times}(x-a)$, evaluating at $t \in \mathbb F_p$
kills the second term whenever $t \ne 0$:

$$\mathrm{mp}_p(t) \equiv t \ (t \not\equiv 0), \qquad \mathrm{mp}_p(0) \equiv 1 .$$

**So Jan's table is the identity map on $\mathbb F_p$ with $0 \mapsto 1$** — verified verbatim at
$p = 3,5,7,11$ over $x = 0..2p$, e.g. $p=7$: `{1,1,2,3,4,5,6,1,1,2,3,4,5,6,1}`. Yes, it is
forced.

**M3 ✅ — and it has a name.** `Factor[..., Modulus -> p]` returns a single factor at every
$p = 3..23$. Reason: reversing $\mathrm{mp}_p$ gives $x^p \,\mathrm{mp}_p(1/x) = x^p - x + 1$,
an **Artin–Schreier polynomial**. Over $\mathbb F_p$ the map $y \mapsto y^p - y$ is identically
zero, so $x^p - x - a$ is irreducible for every $a \ne 0$; here $a = -1$. Hence
$\mathrm{mp}_p \bmod p$ is irreducible and its roots generate $\mathbb F_{p^p}$.

### 16.2 Rational slopes

**M4 ✅ 12/12** (at $3/2, 5/2, 5/3, 5/4, 7/2, 7/3, 7/4, 7/5, 7/6, 11/2, 11/3, 13/2$). For a
**prime numerator** $a$, Frobenius still bites at the kernel level:

$$(1-x)^{a+b} - 2(1-x)^b + 1 \;\equiv\; 1 - (1-x)^b\bigl(1+x^a\bigr) \pmod a,$$

so on $\mathbb F_a$ (where $t^a = t$) the kernel value is simply $1 - (1-t)^b(1+t)$ — always $0$
at $t=0$ and $1$ at $t=-1$.

**M5: no value table, but the factorisation is fully explained.** For $b \ge 2$ the constant is
a $b$-fold subset product, and the values of $P$ on $\mathbb F_a$ are structureless — nothing
like the integer-slope identity map:

| $a/b$ | $\deg P$ | $P(t) \bmod a$, $t = 0..a-1$ |
|---|---|---|
| 3/2 | 6 | 1, 0, 1 |
| 5/3 | 35 | 2, 4, 2, 2, 4 |
| 5/4 | 70 | 1, 0, 3, 2, 1 |
| 7/3 | 84 | 4, 1, 4, 1, 2, 3, 5 |
| 7/6 | 924 | 1, 0, 1, 1, 1, 1, 1 |
| 13/2 | 91 | 2, 6, 1, 4, 0, 4, 8, 12, 2, 11, 10, 10, 7 |

*(One unexplained observation, recorded rather than claimed: the three $p = q+1$ slopes in the
table — $3/2$, $5/4$, $7/6$ — all have $P(1) \equiv 0 \pmod a$, while the $q = 2$ slopes put
their zero elsewhere ($t = 2, 6, 10, 4$ at $a = 5, 7, 11, 13$). Three data points with no
mechanism is a coincidence until shown otherwise.)*

The *degrees*, however, are not structureless:

> **M5''.** The factor degrees of $P \bmod r$ are the orbit sizes of **Frobenius acting on the
> $q$-subsets** of the roots of $\widetilde N \bmod r$ — Frobenius permutes the $z_i$ with cycle
> type equal to the degrees of the irreducible factors of $\widetilde N \bmod r$, and carries
> $\prod_{i \in S} z_i$ to $\prod_{i \in \sigma(S)} z_i$ — *refined* wherever two subsets in one
> orbit have equal product.

**16 of 21 exact, the other 5 strict refinements** (`16_output.txt`). Cleanest case: at $5/3$,
$\widetilde N$ is irreducible of degree 7 mod both 3 and 5, so Frobenius is a 7-cycle and
$\binom{7}{3} = 35$ splits into exactly 5 orbits of size 7 — and $P$ factors as
$\{7,7,7,7,7\}$. Likewise $7/3 \bmod 7$: cycle type $(1,8)$ predicts $\{4,8^{10}\}$, observed
$\{4,8^{10}\}$.

Two corrections to my own first pass (`15_output.txt`): (i) at $5/2$ I compared against
`mp[5/2]`, the degree-9 *minimal* polynomial, when the orbit count predicts the full degree-15
subset-product polynomial — the one slope where they differ, and with $P$ the two agree exactly
at $r = 5, 7$; (ii) my greedy `refinesQ` checker is incomplete and reports `False` at
$7/3, r=5$, but that case does refine: the $3$ is kept, one $6$ stays and the other splits
$6 \to 3+3$, reproducing $\{1,2,2,3,3,3,4,4,4,4,6,12,12,12,12\}$ exactly.

**API note.** `First @ BeattyBarrierConstant[...] @ x` breaks at $k = 2$, where the exact value
comes back as the radical $(3-\sqrt5)/2$ rather than a `Root` object. `MinimalPolynomial[c, x]`
is the robust form and is what these scripts use.

**Provenance of `14_output.txt`.** The first run of script 14 had to be stopped. Its M5 block
called `MinimalPolynomial` on the exact constant, which above the `"Reduce"` limit is an
unreduced product of `Root` objects; reducing and printing those produced six single lines of
624 KB each (a 3.7 MB output file) and then stalled. The M5 block was rewritten to use the
exact compound-matrix $P$ instead — which is also the right object, since at $5/2$ the minimal
polynomial is a proper factor of $P$ — and re-run clean. M1–M4 completed in the first run and
are unchanged; only the M5 value table was regenerated. (A second, dumber bug in that rewrite:
`kerPoly` is not defined at the top of script 14, so the first patched version silently built
empty matrices. Fixed.)

---

## 17. The degree of the approximants (Jan's follow-up)

The §15.1 by-product presented $C(\alpha)$ as a limit of algebraic numbers. **Their degree is not
fixed — it explodes**, and this matters for how much the statement is worth.

$\deg C(p_k/q_k) = \binom{p_k+q_k-1}{\,q_k}$ (provably $\le$; exactly, conjecturally, by §11.3),
against an error $\lvert C(p_k/q_k) - C(\alpha)\rvert \asymp q^{-3/2}\mu(\alpha)^{q}$. For
$\varphi$, with $\mu = 0.92900$:

| $p/q$ | $q$ | $n$ | $\deg C$ | correct digits |
|---|---|---|---|---|
| 21/13 | 13 | 33 | $5.7\cdot10^{8}$ | 2.1 |
| 55/34 | 34 | 88 | $2.7\cdot10^{24}$ | 3.4 |
| 144/89 | 89 | 232 | $6.5\cdot10^{65}$ | 5.8 |
| 377/233 | 233 | 609 | $3.1\cdot10^{174}$ | 11.0 |
| 610/377 | 377 | 986 | $1.9\cdot10^{283}$ | 15.9 |

Asymptotically $\log_2 \deg \approx n\,H\bigl(q/n\bigr) \approx 2.51\,q$ while
$-\log_2(\text{error}) \approx 0.106\,q$, a ratio of about **24**: each extra correct *bit* costs
a factor $2^{24}$ in degree, i.e. roughly **21–22 orders of magnitude of degree per extra
decimal digit** (measured: 67 then 109 orders of magnitude between the last three rows).

**Consequence — do not oversell this.** Approximation by algebraic numbers of *unbounded,
exponentially growing* degree, and of astronomical height (the constant term alone is
$(p-q)^{\binom{n-1}{q-1}}$), carries **no Diophantine information**: Roth/Schmidt-type
transcendence criteria need the degree bounded. So this construction says nothing about the
paper's open question 2, whether $C(\varphi)$ is algebraic. It is a *representation*, not an
approximation scheme.

What does stay low-degree is the **ingredients**: the kernel roots $y_i$ have degree
$\le n = p+q-1$, growing only *linearly* in $q$. The precise statement is therefore: $C(\alpha)$
is a limit of $q$-fold products of algebraic numbers of degree $\le p+q-1$ — and it is the
product, not the ingredients, that blows the degree up.
