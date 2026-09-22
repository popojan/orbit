# 2026-09-22 — Irreducibility of the kernel polynomial is a theorem (Schinzel); Galois certificates for every slope with $p+q \le 100$; paper revision

## 0. Provenance and gating

Jan (morning): *"proceed with the open directions and consequences for the paper."*

The open directions are §12 / §5 of `../2026-09-21-cs-closed-form-palindromic/README.md` and
the ten accumulated paper items in the project memory. Gate-checks (Socratic protocol, CLAUDE.md)
run before any work:

| direction | gate verdict |
|---|---|
| 1(i) Is $N_{p/q}(y) = (y^{p+q} - 2y^q + 1)/(y-1)$ irreducible for all coprime $p > q$ except $(5,2)$? | **Literature, not compute.** Schinzel, *Acta Arith.* 11 (1965) 1–34 obtained this morning from the Polish digital library (`papers/schinzel-1965-trinomials.pdf`, scan, no text layer). PASS: it was the one outstanding literature task. |
| 1(ii) Is $\mathrm{Gal}(N)$ transitive on $q$-subsets? | **Improve the certificate, not the search.** The 2026-09-21 script demanded a Frobenius type $(c, 1^{n-c})$, whose density in $S_n$ is $1/(c\,(n-c)!)$ — that is why 8 slopes stayed uncertified. A prime cycle of length $c > n/2$ already forces primitivity (lemma below), and any type containing one such part has density $1/c$. PASS: direct completion of a theorem's hypothesis, no new construction. |
| 2 Second sporadic beyond $p+q \le 200$ | **Superseded** if S1 holds (a theorem beats a census). Not run. |
| 3 Irrational-slope limit object of the closed form | Gate-killed on 2026-09-21 (channel mismatch). Not pursued. |
| Paper consequences (items 1–10 of the memory list) | Editorial; applied today, in order. |

**Lemma (primitivity from a long prime cycle).** Let $G \le S_n$ be transitive and contain a
$c$-cycle with $c$ prime and $c > n/2$. Then $G$ is primitive. *Proof.* Suppose $G$ preserves a
block system with $k = n/b$ blocks of size $b$, $1 < b < n$. The $c$-cycle $\sigma$ permutes the
blocks with order dividing $c$; since $k \le n/2 < c$ it fixes every block, and on each block it
acts with order dividing $c$, so it is a $c$-cycle inside a block or trivial there; a $c$-cycle
inside a block needs $b \ge c > n/2$, hence $b = n$. Contradiction. $\square$

With Jordan's theorem (primitive + $c$-cycle, $c$ prime $\le n-3$ ⟹ $G \supseteq A_n$) the
certificate for a slope is therefore: **$N$ irreducible over $\mathbb Q$ (transitivity) and one
prime $r \nmid \operatorname{disc} N$ whose factorisation type contains a prime part $c$ with
$n/2 < c \le n-3$.** (Dedekind: the type is the cycle type of a Frobenius element. The other
parts sum to $n - c < c$, so $\sigma^{\mathrm{lcm}(\text{other parts})}$ is a genuine $c$-cycle.)
A prime in $(n/2, n-3]$ exists for every $n \ge 8$ (checked in the script; for $n \le 7$ the
2026-09-21 certificate is used).

## 1. Pre-registered hypotheses — written before any script was run

**S1 (Schinzel) 🤔 → see §3.** Reading of the scan, p. 4 (low resolution, to be confirmed on a
220 dpi crop): *"Theorems 3 and 4 generalize the results of papers [1], [3] and [2] … in the form
$A(1,\pm1,\pm1) = 0$, $A(1,\pm2,\pm1) = B(1,\pm2,\pm1) = 7$, $A(1,\pm p,\pm1) \le 4^{p^2}$."*
Theorem 3 (i): if $K(ax^n + bx^m + c)$ is reducible then $n/(n,m) \le A(a,b,c)$, where $K$
strips the cyclotomic factors. With $(a,b,c) = (1,-2,1)$, $n = p+q$, $m = q$, $\gcd = 1$:
**$N$ reducible ⟹ $p+q \le 7$.** Theorem 4 gives the cyclotomic part: for $c = \varepsilon a
+ \eta b$ with $\varepsilon = \eta = -1$ and $an\varepsilon + bm\eta = 2m - n \ne 0$ it is
$x^{d} - 1$, $d = (n,m) = 1$, i.e. exactly the factor $y - 1$ we divide out. So $K(y^{p+q}
- 2y^q + 1) = N$.
- *Prediction:* the primary source for the constant 7 is [3] = Schinzel, *Colloq. Math.* 9
  (1962) 291–296 (a Zarankiewicz problem on consecutive powers of irrationals), with a
  correction in *Colloq. Math.* 12 (1964) 289. The coprime slopes with $p+q \le 7$ are
  $2, 3, 4, 5, 6, 3/2, 5/2, 4/3$; the 2026-09-21 census has $N$ reducible only at $5/2$.
- *Confirms:* the crop reads "7"; Theorem 3's hypotheses contain our case; the correction does
  not touch the constant.
- *Falsifies:* a different constant, or a hypothesis of Theorem 3 that excludes $|b| = 2$.
- *Consequence if confirmed:* **Theorem.** $N_{p/q}$ is irreducible for every coprime
  $p > q \ge 1$ except $(p,q) = (5,2)$, where $N = (y^3+y+1)(y^3+y^2-1)$. Proof = Schinzel +
  the eight-slope check. Open direction 1(i) closes without compute.

**S2 (certificates) 🤔.** `scripts/01_prime_cycle_certificates.wl`: for every coprime
$p > q \ge 1$ with $p + q \le 100$, $n = p+q-1 \ge 8$, a prime $r < 10^5$ with the certificate
type exists.
- *Prediction:* 100 % certified, including the eight slopes left open on 2026-09-21
  ($23/3, 21/4, 21/5, 13/7, 19/7, 11/9, 15/11, 19/11$); mean number of primes tried
  $\approx 1/\sum_{c} 1/c$ over primes $c \in (n/2, n-3]$, i.e. of order $n/\#\{c\}$ — for
  $n = 30$ about 7.
- *Falsifies (inconclusively):* a slope with no certificate below $10^5$ — reported as "not
  certified", never as a counterexample.

**S3 ($S_n$, not $A_n$) 🤔.** For every certified slope some Frobenius type up to the same
bound is an odd permutation ($n - \#\text{parts}$ odd), so $\mathrm{Gal}(N) = S_n$ exactly.
- *Prediction:* 100 %. *Falsifies:* a slope whose types are all even up to $10^5$ — would
  suggest $\operatorname{disc} N$ is a square and $\mathrm{Gal} = A_n$; to be checked by
  `Discriminant` if it happens.

**S4 (consequence, no new compute).** For a slope with $\mathrm{Gal}(N)$ transitive on
$q$-subsets, every $\Pi_S(1) = \prod_{i\in S}(1-y_i)$ is a conjugate of $C = \Pi_{S_0}(1)$, each
value with the same multiplicity $k$, so $P = m_C^{\,k}$ and $|\mathrm N(C)| =
(p-q)^{\binom{n-1}{q-1}/k}$; hence $C$ is a unit ⟺ $m_C$ palindromic ⟺ $p = q+1$.
*Sharpening of 2026-09-21 §11.3:* the distinctness of the $\Pi_S(1)$ (D3) is **not** needed for
the palindromic criterion, only for $\deg C = \binom nq$. With S1–S3 the criterion is PROVEN
for every coprime slope with $p+q \le 100$ (integers unconditionally), and in general it is
conditional on the single statement $\mathrm{Gal}(N_{p/q}) \supseteq A_{p+q-1}$.

**S5 (paper).** All ten memory items applied to `docs/papers/lattice-paths-beatty-barrier.tex`;
`pdflatex` twice with zero errors and no undefined references; every number written into the
paper today comes from a saved script output (`01_output.txt`, `02_output.txt`, or the
2026-09-21 outputs cited by path).

**Considered and rejected before starting.**
- *Proving $\mathrm{Gal}(N) = S_n$ for all slopes from the trinomial-Galois literature*
  (Osada 1987, Cohen–Movahhedi–Salinier 1999): those theorems assume the trinomial itself is
  irreducible; ours has the rational root $1$. Not applicable as stated; left as a conjecture.
- *Extending the reducibility census to $p+q \le 300$:* pointless once S1 holds.

## 2. Scripts

- `scripts/01_prime_cycle_certificates.wl` — S2, S3. Output `01_output.txt`.
- `scripts/02_paper_identities.wl` — numerical re-checks of the identities written into the
  paper today (reflection identity, floor-free envelope). Output `02_output.txt`.

## 3. Results

### S1 ✅ CONFIRMED — and in a stronger form: the primary source states our theorem verbatim

`papers/schinzel-1962-zarankiewicz.pdf` (Colloq. Math. 9 (1962) 291–296, DOI
10.4064/cm-9-2-291-296, downloaded from IMPAN; 4-page scan, French), **Théorème 1:**

> *Les nombres $n$ et $m$ étant des entiers tels que $n > m > 0$ et $n \ne 2m$, le polynôme
> $g(x) = (x^n - 2x^m + 1)/(x^{(n,m)} - 1)$ est irréductible, à l'exception des cas
> $n = 7k, m = 2k$ et $n = 7k, m = 5k$, dans lesquels $g(x)$ est un produit de deux facteurs
> irréductibles, à savoir $(x^{3k} + x^{2k} - 1)(x^{3k} + x^k + 1)$ et
> $(x^{3k} + x^{2k} + 1)(x^{3k} - x^k - 1)$ respectivement.*

With $(n, m) = (p+q, q)$ coprime this is exactly: **$N_{p/q}$ is irreducible for every coprime
$p > q \ge 1$ except $(p,q) = (5,2)$** (the other exception, $(2,5)$, has $p < q$), with
precisely the factorisation found on 2026-09-21. No constant $A(a,b,c)$ is needed; the 1965
reading "$A(1,\pm2,\pm1) = B(1,\pm2,\pm1) = 7$" is consistent ($n/(n,m) = 7$ in both exceptional
families) and the 1965 reference list (p. 34) confirms that the sentence attributes it to [3] =
this 1962 paper. The proof is Ljunggren's method (a factor must be reciprocal, then a
coefficient comparison). The *Correction* in Colloq. Math. 12 (1964) 289 was not obtained;
the theorem as printed agrees with the 2026-09-21 census (one reducible slope among 6115 with
$p+q \le 200$), so the risk that the correction touches Théorème 1 is low but not zero.

**Context worth keeping.** Zarankiewicz asked whether four terms of $y, y^2, y^3, \dots$ ($y$
irrational) can form an arithmetic progression. Three terms $y^a < y^b < y^c$ do iff
$y^{c-a} - 2y^{b-a} + 1 = 0$: **the roots of the kernel polynomial are exactly the numbers
whose powers $1, y^q, y^{p+q}$ are equally spaced**, and the master equation
$2t - 1 = y^{p+q}$ says $t = y^q$ is the midpoint. Schinzel's Théorème 2 (two such trinomials
share only the roots of $x^{(n,m,p,q)} - 1$ unless $\langle n,p\rangle = \langle 2m,2q\rangle$)
answers the four-term question negatively. For integer slopes: the ruin probability $\rho_k$
is the number whose powers $1, \rho, \rho^{k+1}$ are in arithmetic progression.

**Consequence:** open direction 1(i) is CLOSED by citation; extending the reducibility census
is moot.

### S2 ✅ CONFIRMED — `01_prime_cycle_certificates.wl` / `01_output.txt`

First run as pre-registered, $p+q \le 100$: 1521 slopes, 1520 certified, 16 s. Jan asked where
the bound 100 came from — it was only the scan bound — so the run was **extended to $p+q \le 200$**
(matching the reducibility census already cited in the paper); beyond 100 transitivity is taken
from Schinzel's theorem instead of being re-checked by `IrreduciblePolynomialQ`. Final figures:

| | |
|---|---|
| coprime slopes $p > q \ge 1$, $p+q \le 200$ | 6115 |
| $N$ reducible | 1 ($5/2$) |
| certified $\mathrm{Gal}(N) \supseteq A_n$ | **6114 / 6114** (1520 with $p+q \le 100$, 4594 above) |
| not certified | 0 |
| via the long-prime-cycle certificate ($n \ge 8$) | 6105, certifying primes $r \le 379$ |
| via the 2026-09-21 certificate ($n \le 7$: $2,3,4,5,6,7,3/2,4/3,5/3$) | 9, primes $\le 263$ |
| squarefree primes tried per slope | mean 8.1, max 75 |
| time | 129 s |

The pre-registered estimate (about 7 primes at $n = 30$) matches the mean. The eight holdouts
of 2026-09-21 — $23/3, 21/4, 21/5, 13/7, 19/7, 11/9, 15/11, 19/11$ — are certified with
$r = 53, 5, 61, 13, 37, 37, 11, 7$ and prime cycles $c = 17, 17, 19, 13, 19, 11, 17, 17$; the
largest case, slope $199$ ($n = 199$), needed five primes ($r = 13$, $c = 191$). The 2026-09-21
script had insisted on the type $(c, 1^{n-c})$; the lemma in §0 (transitive + prime cycle
$> n/2$ ⟹ primitive) lets any type containing one long prime part serve, density $1/c$
instead of $1/(c\,(n-c)!)$.

### S3 ✅ CONFIRMED — $\mathrm{Gal}(N) = S_n$ exactly, 6114 / 6114

An odd Frobenius type was found at a prime $\le 47$ for every certified slope ($\le 7$ for the
nine small ones), so $\mathrm{Gal}(N) \not\subseteq A_n$.

### S4 — the palindromic criterion, and a correction to 2026-09-21

With S1–S3, **"$C(p/q)$ is a unit ⟺ its minimal polynomial is palindromic ⟺ $p = q+1$" is
PROVEN for all 6115 coprime slopes with $p+q \le 200$** (6114 by the theorem, $5/2$ by direct
computation) **and for all integer slopes** (singletons: transitivity = irreducibility =
Schinzel). In general it is conditional on one statement, $\mathrm{Gal}(N_{p/q}) \supseteq
A_{p+q-1}$ (Conjecture in the paper). Distinctness of the subset products (2026-09-21's D3)
is *not* needed: under transitivity $P = m_C^{\,k}$ and the norm argument goes through with
$|\mathrm N(C)| = (p-q)^{\binom{n-1}{q-1}/k}$; D3 is needed only for $\deg C = \binom nq$.

⚠️ **Correction to 2026-09-21 §3.4 (A7) and STATUS item 4.** The direction
"$p = q+1$ ⟹ palindromic" was recorded there as proven *unconditionally*. The argument shows
that the **multiset** of all $\binom{2q}{q}$ subset products is closed under $x \mapsto 1/x$,
hence $P(x) = \prod_S (x - \Pi_S(1))$ is self-reciprocal; but the minimal polynomial of $C$ is
self-reciprocal only if $1/C = \Pi_{S_0^c}(1)$ lies in the **Galois orbit** of $C$, and that is
the same subset-transitivity hypothesis as the converse (a self-reciprocal $P$ can factor into
reciprocal *pairs* of distinct irreducibles; a unit need not have a palindromic minimal
polynomial — $\varphi$ is the standard example). What *is* unconditional at $p = q+1$: $C$ is a
unit, $1/C = N_+(1)$, and $1/C$ is a subset product. Every *certified* statement is unaffected
(transitivity holds there); the paper's Theorem states (b) and (c) in the corrected form.

### 02 — numerical re-checks of the identities written into the paper (`02_output.txt`)

| identity | slopes | agreement |
|---|---|---|
| reflection: $C = \exp(-\sum P(S_n < n/\alpha)/n)$, $C^-$ with $\le$ | $3/2, 2, 5/2, 5/3, \varphi, \sqrt2, \pi$ | 0 to 40 digits (paclet `Series` both barriers) |
| floor-free series $= U = 1 - \rho_0$ and $= L = (1-\rho_0^\alpha)/2$ | $3/2, 5/2, 8/5, \varphi, 2, 3$ | 0 to 40 digits |
| $N_-(1) = C$, $N_-(0) = -C/(2C^-)$ (sign included), $N_+(1) = (p-q)/C$ | $3/2, 5/2, 4/3, 7/3, 7/4, 8/5, 3$ | 0 to 39 digits |
| Lundberg root $\theta^*$: $1/(1+\theta^*) = \rho_0$, $\theta^* = 2L$, $2\theta^*/(1+\theta^*) = 2U$ | $3/2, \varphi, 3$ | 0 to 40 digits |

**Lesson (recorded, cheap to forget):** the first run showed 1e−2 "violations" of the
reflection identity at rational slopes only. Cause: `Ceiling[n/a]` with `a` a 50-digit *machine*
approximation of $3/2$ at the columns where $n/\alpha$ is an exact integer; the fix is
`Ceiling[n/al]` with the exact slope. The identity was never in doubt; the check was.

### S5 ✅ — paper revision applied (`docs/papers/lattice-paths-beatty-barrier.tex`, 41 pp.)

Compiles with `pdflatex` ×2 + `bibtex`: no errors, no undefined references or citations; the only
two overfull boxes (6.8 pt in the Bizley-ratio display, 1.5 pt in the jump theorem) are
pre-existing; none of the new material overflows. Diff: +662 /
−28 lines in the .tex, +48 in `references.bib` (Schinzel 1962, Schinzel 1965, Ljunggren 1960,
Banderier–Lackner–Wallner 2020, Besicovitch–Taylor 1954; Bremner 1981 deliberately *not* added —
no longer needed).

| memory item | where it went |
|---|---|
| 1 reflection remark | `cor:reflection` after Cor. [Values at irrational slopes], with the $\sup n/(1+S_n)$ duality and proof |
| 2 jump-ratio corollary + Euler product | `cor:ends` (§6, geometric mean, unit, sign of $N_-(0)$) and `cor:euler` after Example [Slope 3/2] (§7) |
| 3 rewritten OQ 3 | superseded by 6 |
| 4 devil's staircase inverse | §10 intro paragraph, Besicovitch–Taylor, box dimension 0 |
| 5 floor-free envelope | `prop:floorfree` after Cor. [The smooth band], full proof (Gamma embedding, Wald martingale for the ladder height, Spitzer) |
| 6 OQ 3 → theorem | `thm:palindromic` (a)(b)(c) + `prop:schinzel` + `prop:certified` ($p+q \le 200$, with the sentence that the bound is only where the computation stopped) + `cor:palindromic-certified` + `conj:galois` in the new §6.6 |
| 7 OQ 4 → partial answer | `thm:palindromic`(a),(c); new OQ "distinctness of the conjugates"; table of degrees/norms |
| 8 closed form as B–W instance | `thm:closedform` with full proof, `lem:ycoordinate` (bijection $y \mapsto y^q$, squarefreeness via convexity), B–W Metatheorem 8.8 + BLW 2020 cited, novelty limited to the mixed subsets |
| 9 norm proposition | `cor:norm` + the $5/2$ remark (orbits $3^0, 3^2, 3^3$) |
| 10 Euler product at irrational slopes | paragraph after `cor:euler`: $2\cdot10^{-15}$ at $\pi$, $1.3\cdot10^{-5}$ at $\sqrt3$, $7\cdot10^{-4}$ at $\sqrt2$ (from 2026-09-21 `13_output.txt`) |

Also: intro paragraph on rational slopes extended; the remark after the $3/2$ polynomial now
explains $1/C(3/2) = N_+(1)$; hierarchy table row updated; Remark [Approximation by algebraic
numbers] rewritten with the degree explosion ($2^{2.5q}$ vs $2^{-0.106q}$); a "Kernel roots ↔
algebraic number theory" bullet in the summary of connections; open questions 1, 2, 6 extended
and 3, 4 replaced by "Galois group" and "distinctness".

### Considered and rejected (post-run)

- **Certificates far beyond $p+q \le 200$.** Cheap (about 8 modular factorisations per slope),
  but only a bigger number; the conjecture stays a conjecture. Stopped at 200 to match the
  census bound already in the paper.
- **Removing the conjecture via trinomial Galois theory.** The published theorems need the
  trinomial irreducible; ours has the root $1$. A ramification argument on the explicit
  trinomial discriminant might work — speculative, not started.

## 4. Open after this session

1. **Conjecture:** $\mathrm{Gal}(N_{p/q}) = S_{p+q-1}$ for all coprime $p > q$, $(p,q) \ne (5,2)$.
   Certified to $p + q \le 200$. This is now the only gap in "palindromic ⟺ $p = q+1$".
2. **Distinctness** of the $\binom nq$ subset products (⟹ $\deg C = \binom nq$): 43/43 exact
   cases, no argument.
3. **Schinzel's 1964 correction** — obtain and check that it does not touch Théorème 1.
4. **Paper release:** still no tag, no PDF (PDFs are not committed). Jan's call.

## 5. Jan's question: what would a proof of the $S_n$ conjecture take? — `scripts/03_ramification_sketch.wl`

**Strategy (Osada-type, ramification + Minkowski).** $G = \mathrm{Gal}(N)$ is generated by its
inertia groups: the subgroup $H$ they generate is normal and $K^H/\mathbb Q$ is unramified at
every finite prime, so $K^H = \mathbb Q$ (Minkowski). If every inertia group is trivial or a
single transposition, $G$ is generated by transpositions, and a transitive group generated by
transpositions is $S_n$ (the transposition graph is connected). Transitivity is Schinzel.

**Inertia at an odd prime $r$ is at most a transposition — provable.** If $N \bmod r$ has a
repeated root $y_0$ then $T = y^{p+q} - 2y^q + 1$ has one, and $T'(y_0) = 0$, $T(y_0) = 0$ give
$y_0^p = 2q/(p+q)$, $y_0^q = (p+q)/(2p)$ (the cases $r \mid p$, $r \mid q$, $r \mid p+q$ each
lead to $T(y_0) \ne 0$ or $y_0 = 0$). With $\gcd(p,q) = 1$ this pins $y_0$ down: **at most one
repeated root**, and $y_0^2 T''(y_0) = 2pq\,y_0^q \ne 0$ makes it **exactly double**. It is
$y_0 = 1$ iff $r \mid p - q$, and then $1$ is simple for $N = T/(y-1)$, so such $r$ are
unramified. Hensel: $N = f_2 g$ over $\mathbb Z_r$ with $g$ squarefree mod $r$ (unramified) and
$f_2$ quadratic — ramified (inertia = the transposition of its two roots) or not (trivial).
Numerically (R2, R3): for all 89 slopes with $p+q \le 24$ every odd prime dividing
$\operatorname{disc} N$ has exactly one repeated factor, linear, of multiplicity 2, and never
divides $pq(p+q)(p-q)$. Also R1: $|\operatorname{disc} N| = |D|/(p-q)^2$,
$D = (p+q)^{p+q} - 2^{p+q}p^pq^q < 0$ (Swan's trinomial discriminant).

**The prime 2 decides everything.** $T' \equiv (p+q)\,y^{p+q-1} \pmod 2$.
- $p + q$ **odd**: $T'$ has only the root $0$, $T(0) = 1$, so $2$ is unramified, every ramified
  prime is odd, and the argument above is complete: **$\mathrm{Gal}(N) = S_{p+q-1}$ for all
  coprime $p > q$ with $p+q$ odd** — a theorem modulo writing out the local lemma (standard).
  Status: ✅ proof sketch complete, not yet in the paper.
- $p + q$ **even** ($p, q$ odd): $T' \equiv 0$, $N \bmod 2 = (y^{m}+1)^2/(y+1)$ with
  $m = (p+q)/2$, wild ramification, $v_2(\operatorname{disc} N) = p+q-2$ in all 44 cases
  (R4). The inertia group at $2$ is a $2$-group whose elements may be products of several
  disjoint transpositions, so "generated by transpositions" is not available a priori. **This
  is the real obstacle.** Reduction: $H_{\mathrm{odd}} := \langle$tame transpositions$\rangle$
  is normal in $G$, hence a product of symmetric groups on blocks of equal size, $k$ blocks
  with $k \mid n = p+q-1$ **odd**; $G/H_{\mathrm{odd}}$ is the Galois group of a field
  unramified outside $\{2,\infty\}$ acting transitively on the $k$ blocks. So the conjecture
  for $p+q$ even ⟺ that field is $\mathbb Q$ ⟺ the $2$-inertia lies in $H_{\mathrm{odd}}$.
  Routes: (i) a theorem that no transitive permutation group of odd degree $k > 1$ arises from
  an extension of $\mathbb Q$ unramified outside $2$ (true for $k = 3$ — no cubic field is
  ramified only at $2$ — the general statement is Harbater/Jones–Roberts territory, not
  checked); (ii) an explicit $2$-adic factorisation of $N$ (Newton polygons of the factors
  lifting $\Phi_{2d}(y)^2$) showing the $2$-inertia is generated by suitable elements.
  R5: every $p+q$ even slope in range has at least one odd ramified prime, so a transposition
  always exists; in general $|D| \gg 2^{p+q-2}(p-q)^2$ gives that too.

**Honest scope.** Nothing here is in the paper yet (Jan's call); the sketch was run as
pre-registered checks R1–R5 (R1's first failure was a sign error in the check, $D < 0$, not in
the mathematics). What the sketch changes: the conjecture splits into a provable half
($p+q$ odd) and a genuinely open half ($p+q$ even) whose difficulty is the wild inertia at $2$.

## 6. Paper edit, points 1–2 (Jan's go-ahead; the even case is postponed)

Jan: *"souhlasím, zatím body 1 a 2, pak bychom se přeorientovali na iracionální sklony, dotažení
důkazu pro sudá p+q zatím odložíme."* Value assessment recorded in the conversation: a full
proof of the $S_n$ conjecture removes exactly one hypothesis from the palindromic theorem and
touches nothing analytic (open questions 1, 2, $c_1$); the odd half is cheap, the even half is a
separate algebraic-number-theory project. Gate: do the cheap half, park the rest.

**Pre-registered (before editing the paper).**
- **T1.** *Theorem.* For coprime $p > q \ge 1$ with $p+q$ odd and $(p,q) \ne (5,2)$,
  $\mathrm{Gal}(N) = S_{p+q-1}$. Proof = §5 steps 1–4 written out: (1) a repeated root of
  $N \bmod r$ forces $r$ odd, $r \nmid pq(p+q)(p-q)$, and a unique double root $\bar y_0 \in
  \mathbb F_r$ with $N \equiv (y-\bar y_0)^2 \bar g$, $\bar g$ squarefree; (2) Hensel ⟹
  $N = f_2 g$ over $\mathbb Z_r$, splitting field $= L_g L_2$ with $L_g$ unramified and
  $[L_2 : \mathbb Q_r] \le 2$, so the inertia group has order $\le 2$ and its nontrivial
  element swaps the two roots of $f_2$; (3) Minkowski ⟹ $G$ is generated by its inertia groups;
  (4) transitive + generated by transpositions ⟹ $S_n$. No new computation; R1–R5 of §5 are
  the sanity checks. *Falsified by:* a gap found while writing (would be reported as such).
- **T2.** The conjecture is restated for $p+q$ even only, in the equivalent reduced form
  "the splitting field of $N$ has no subfield $\ne \mathbb Q$ unramified outside $2$", with the
  obstacle named ($2$ wildly ramified, $v_2(\operatorname{disc} N) = p+q-2$ observed).
- **T3.** Corollary [palindromic criterion] gains "$p+q$ odd" alongside "$p+q \le 200$" and
  "integer slopes"; intro and open question 3 updated; paper compiles clean.

**Not done, by decision:** the even case. Next direction after this edit: irrational slopes.

**Result (T1–T3) ✅.** Written into `docs/papers/lattice-paths-beatty-barrier.tex`, §6.6:
Theorem [The Galois group for odd $p+q$] (`thm:galois-odd`) with the four-step proof (unique
double root in $\mathbb F_r$; Hensel and the order-$\le 2$ inertia; Minkowski; transitive +
transpositions), Remark [Even $p+q$] naming the obstacle, Conjecture restated for even $p+q$ in
the reduced form, Corollary [palindromic criterion] extended to "$p+q$ odd or $p+q \le 200$ or
integer", intro and open question 3 updated; `\F` macro added. No gap surfaced while writing;
the one point that needed care is that the argument never uses tameness, only
$[L_2:\mathbb Q_r] \le 2$. Compile status in §7 below.

## 7. Compile status after T1–T3

`pdflatex` ×2 + `bibtex`: 42 pages, no errors, no undefined references; the same two
pre-existing overfull boxes only. Committed together with STATUS.md and the docs index.
