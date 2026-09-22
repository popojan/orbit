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

*(empty at pre-registration; filled after the runs)*
